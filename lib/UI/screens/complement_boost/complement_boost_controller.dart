import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/screens/profile_screen_dir/profile_screen_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/rewards_api_repository.dart';
import 'package:neho_app/infrastructure/shared/revenuecat_service.dart';
import 'package:purchases_flutter/purchases_flutter.dart';


class ComplementBoostController extends GetxController {
  final IRewardsAPIRepository rewardsAPIRepository;

  ComplementBoostController({required this.rewardsAPIRepository});

  late PageController pageController;
  RxInt selectedPlanIndex = 0.obs;
  Map<String, dynamic> selectedPlan = {};
  bool isLoading = true;

  final List<Map<String, dynamic>> plans = [];


  @override
  Future<void> onInit() async {
    pageController = PageController(viewportFraction: 0.38, // Shows part of next/previous card
      initialPage: selectedPlanIndex.value,);
      
    loadProducts();
    super.onInit();
  }

  Future<void> loadProducts() async {
    isLoading = true;
    update();

    log("ComplementBoost: Fetching offerings...");
    
    try {
      final offerings = await RevenueCatService.instance.getOfferings();
      final boostOffering = offerings?.getOffering(RevenueCatService.complimentBoostOfferingId);

      plans.clear();

      if (boostOffering != null && boostOffering.availablePackages.isNotEmpty) {
        log("ComplementBoost: Found offering ${RevenueCatService.complimentBoostOfferingId} with ${boostOffering.availablePackages.length} packages");
        
        List<Map<String, dynamic>> tempPlans = [];
        
        for (var package in boostOffering.availablePackages) {
          final identifier = package.storeProduct.identifier;
          int boostCount = 0;
          
          // Parse boost count (e.g. compliment_30 -> 30)
          final RegExp regExp = RegExp(r'(\d+)$');
          final match = regExp.firstMatch(identifier);
          if (match != null) {
            boostCount = int.parse(match.group(1)!);
          } else {
             // Fallback
             final parts = identifier.split(RegExp(r'[_-]'));
             for (var part in parts) {
               if (int.tryParse(part) != null) {
                 boostCount = int.parse(part);
                 break;
               }
             }
          }

          if (boostCount > 0) {
            tempPlans.add({
              'package': package,
              'product': package.storeProduct,
              'boost_number': boostCount,
              'raw_price': package.storeProduct.price,
              'formatted_price': package.storeProduct.priceString,
            });
          }
        }

        // Sort by boost number descending
        tempPlans.sort((a, b) => (b['boost_number'] as int).compareTo(a['boost_number'] as int));

        // Find base unit price (lowest boost count)
        double? baseUnitPrice;
        if (tempPlans.isNotEmpty) {
           final smallestPack = tempPlans.reduce((curr, next) => (curr['boost_number'] as int) < (next['boost_number'] as int) ? curr : next);
           baseUnitPrice = (smallestPack['raw_price'] as double) / (smallestPack['boost_number'] as int);
           log("ComplementBoost: Base unit price: $baseUnitPrice");
        }

        // Finalize plans
        for (var plan in tempPlans) {
          final double price = plan['raw_price'];
          final int count = plan['boost_number'];
          final double unitPrice = price / count;
          
          // Calculate Savings
          String saveText = '';
          if (baseUnitPrice != null && unitPrice < baseUnitPrice) {
             final double savingPercent = ((baseUnitPrice - unitPrice) / baseUnitPrice) * 100;
             if (savingPercent > 1) { 
               saveText = '${AppConstants.save.tr} ${savingPercent.toStringAsFixed(0)}%';
             }
          }

          // Format per-boost price
          String originalPriceStr = plan['formatted_price'];
          String currencySymbol = originalPriceStr.replaceAll(RegExp(r'[0-9.,]'), '').trim();
          String pricePerBoost = "$currencySymbol${unitPrice.toStringAsFixed(2)}";

          plans.add({
            'product': plan['product'],
            'package': plan['package'],
            'boost_number': count,
            'price': plan['formatted_price'],
            'save': saveText,
            'price_per_boost': pricePerBoost, 
          });
        }

      } else {
        log("ComplementBoost: Offering ${RevenueCatService.complimentBoostOfferingId} not found or empty");
      }

    } catch (e) {
      log("ComplementBoost: Error loading products - $e");
    }

    // Default selection
    if (plans.isNotEmpty) {
      int defaultIndex = 0;
      if (plans.length >= 3) {
        defaultIndex = 1;
      }
      
      selectedPlanIndex.value = defaultIndex;
      selectedPlan = plans[defaultIndex];
      
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (pageController.hasClients) {
          pageController.jumpToPage(defaultIndex);
        }
      });
    }
    
    isLoading = false;
    update();
  }
  
  Future<void> buyComplimentBoost(BuildContext context) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    if (selectedPlan.isEmpty || selectedPlan['product'] == null) {
      Get.snackbar("Error", "Product not available");
      return;
    }

    // prioritizing package purchase 
    final product = selectedPlan['product'] as StoreProduct;
    final package = selectedPlan['package'] as Package?; 

    log("ComplementBoost: Initiating purchase for ${product.identifier}");

    // Show loading indicator if needed
    PurchaseResult result;
    if (package != null) {
         result = await RevenueCatService.instance.purchasePackage(package);
    } else {
         result = await RevenueCatService.instance.purchaseProduct(product);
    }

    if (result.success) {
      log("ComplementBoost: Purchase successful");

      // Call add-boosts API
      final int boostCount = selectedPlan['boost_number'] ?? 0;
      if (boostCount > 0 && context.mounted) {
        log("ComplementBoost: Calling add-boosts API for $boostCount boosts");
        await rewardsAPIRepository.addBoostsRepo(
          context: context,
          addBoostsRequestModel: {
            "counts": boostCount,
            "reason": "Complement boost purchase"
          }, isCosmicBoost: false,
          
        ).then((onValue){
         ProfileScreenController controller = Get.put(ProfileScreenController(authenticationAPIRepository: Get.find()));
          controller.userProfileModel.value.complimentCount = onValue?["compliment_count"] ?? controller.userProfileModel.value.complimentCount;
          controller.update();
        });
      }

      Get.back();
      if(context.mounted) {
        MethodConstants.showCustomToastNotification(
          message: AppConstants.boostPurchased.tr,
          status: 0,
          title: AppConstants.successText.tr,
          toastColor: customColors.successColor!,
          context: context,
        );
      }
    } else {
      log("ComplementBoost: Purchase failed: ${result.message}");
      if (!result.userCancelled && context.mounted) {
        MethodConstants.showCustomToastNotification(
          message: AppConstants.purchasedFailed.tr,
          status: 1,
          title: AppConstants.error.tr,
          toastColor: customColors.errorColor!,
          context: context,
        );
      }
    }
  }

}