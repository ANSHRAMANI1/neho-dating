import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/shared/revenuecat_service.dart';

class SubscriptionController extends GetxController {
  late PageController pageController;
  RxInt selectedPlanIndex = 1.obs;
  
  // RevenueCat state
  RxBool isLoading = true.obs;
  RxBool isPurchasing = false.obs;
  RxString errorMessage = ''.obs;
  RxList<Package> packages = <Package>[].obs;
  
  final RevenueCatService _revenueCatService = RevenueCatService.instance;

  @override
  void onInit() {
    pageController = PageController(
      viewportFraction: 0.56,
      initialPage: selectedPlanIndex.value,
    );
    super.onInit();
    _loadOfferings();
  }

  /// Load available subscription offerings from RevenueCat
  Future<void> _loadOfferings() async {
    isLoading.value = true;
    errorMessage.value = '';
    
    try {
      final offerings = await _revenueCatService.getOfferings();
      
      if (offerings == null) {
        log('RevenueCat: offerings is null');
        errorMessage.value = 'No subscription plans available';
        return;
      }
      
      // Log all available offerings for debugging
      log('RevenueCat: All offerings: ${offerings.all.keys.toList()}');
      log('RevenueCat: Current offering: ${offerings.current?.identifier}');
      
      // First try our specific offering by ID
      final nehoOffering = offerings.getOffering('new_offer');
      if (nehoOffering != null && nehoOffering.availablePackages.isNotEmpty) {
        packages.value = nehoOffering.availablePackages;
        log('Loaded ${packages.length} packages from new_offer');
      } 
      // Then try current/default offering
      else if (offerings.current != null && offerings.current!.availablePackages.isNotEmpty) {
        packages.value = offerings.current!.availablePackages;
        log('Loaded ${packages.length} packages from current offering: ${offerings.current!.identifier}');
      }
      // Try any available offering
      else if (offerings.all.isNotEmpty) {
        final firstOffering = offerings.all.values.first;
        if (firstOffering.availablePackages.isNotEmpty) {
          packages.value = firstOffering.availablePackages;
          log('Loaded ${packages.length} packages from first available offering: ${firstOffering.identifier}');
        }
      }
      
      if (packages.isEmpty) {
        log('RevenueCat: No packages found in any offering');
        errorMessage.value = 'No subscription plans available';
        return;
      }
      
      // Sort packages: weekly, monthly, yearly
      _sortPackages();
      
      // Set initial page to monthly if available
      final monthlyIndex = packages.indexWhere(
        (p) => p.storeProduct.identifier.contains('monthly') || 
               p.packageType == PackageType.monthly
      );
      selectedPlanIndex.value = monthlyIndex >= 0 ? monthlyIndex : 0;
      pageController = PageController(
        viewportFraction: 0.56,
        initialPage: selectedPlanIndex.value,
      );
      
    } catch (e) {
      log('Error loading offerings: $e');
      errorMessage.value = 'Failed to load subscription plans';
    } finally {
      isLoading.value = false;
      update();
    }
  }
  
  /// Sort packages in order: weekly, monthly, yearly
  void _sortPackages() {
    packages.sort((a, b) {
      final order = {
        PackageType.weekly: 0,
        PackageType.monthly: 1,
        PackageType.threeMonth: 2,
        PackageType.sixMonth: 3,
        PackageType.annual: 4,
        PackageType.lifetime: 5,
      };
      
      final aOrder = order[a.packageType] ?? 99;
      final bOrder = order[b.packageType] ?? 99;
      return aOrder.compareTo(bOrder);
    });
  }
  
  /// Retry loading offerings
  Future<void> retryLoadOfferings() async {
    await _loadOfferings();
  }

  /// Get plan display data from a package
  Map<String, String> getPlanData(Package package) {
    final product = package.storeProduct;
    String title;
    String save = '';
    
    // Determine title based on package type
    switch (package.packageType) {
      case PackageType.monthly:
        title = AppConstants.monthly.tr;
        break;
      case PackageType.threeMonth:
        title = AppConstants.quarterly.tr;
        save = '${AppConstants.save.tr} 21%';
        break;
      case PackageType.annual:
        title = AppConstants.yearly.tr;
        save = '${AppConstants.save.tr} 35%';
        break;
      case PackageType.sixMonth:
        title = '6 ${AppConstants.monthly.tr}';
        save = '${AppConstants.save.tr} 25%';
        break;
      case PackageType.weekly:
        title = 'Weekly';
        break;
      case PackageType.lifetime:
        title = 'Lifetime';
        save = 'Best Value';
        break;
      default:
        title = product.title;
    }
    
    return {
      'title': title,
      'price': product.priceString,
      'save': save,
      'description': product.description,
    };
  }

  /// Get friendly period string
  String getPeriodString(Package package) {
    switch (package.packageType) {
      case PackageType.weekly:
        return 'week';
      case PackageType.monthly:
        return 'month';
      case PackageType.threeMonth:
        return '3 months';
      case PackageType.sixMonth:
        return '6 months';
      case PackageType.annual:
        return 'year';
      case PackageType.lifetime:
        return 'lifetime';
      default:
        return 'period';
    }
  }

  /// Check if user has active premium subscription
  bool get isPremium => _revenueCatService.isPremium;

  /// Purchase the selected package
  Future<void> purchaseSelectedPackage() async {
    if (packages.isEmpty) return;
    if (isPurchasing.value) return;
    
    final selectedPackage = packages[selectedPlanIndex.value];
    await purchasePackage(selectedPackage);
  }

  /// Purchase a specific package
  Future<void> purchasePackage(Package package) async {
    isPurchasing.value = true;
    errorMessage.value = '';
    update();
    
    try {
      final result = await _revenueCatService.purchasePackage(package);
      
      if (result.success) {
        log('Purchase successful!');
        // Navigate back or show success
        Get.back(result: true);
      } else if (!result.userCancelled) {
        errorMessage.value = result.message;
        log("User messsage detail ===> ${result.message}");
        _showError(result.message);
      }
    } catch (e) {
      log('Purchase error: $e');
      errorMessage.value = 'Purchase failed. Please try again.';
      _showError('Purchase failed. Please try again.');
    } finally {
      isPurchasing.value = false;
      update();
    }
  }

  /// Restore previous purchases
  Future<void> restorePurchases() async {
    isPurchasing.value = true;
    errorMessage.value = '';
    update();
    
    try {
      final result = await _revenueCatService.restorePurchases();
      
      if (result.success) {
        log('Restore successful!');
        Get.snackbar(
          'Success',
          'Your purchases have been restored!',
          snackPosition: SnackPosition.BOTTOM,
        );
        Get.back(result: true);
      } else {
        errorMessage.value = result.message;
        Get.snackbar(
          'Info',
          result.message,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      log('Restore error: $e');
      errorMessage.value = 'Restore failed. Please try again.';
      _showError('Restore failed. Please try again.');
    } finally {
      isPurchasing.value = false;
      update();
    }
  }

  /// Show error snackbar
  void _showError(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.withValues(alpha: 0.8),
      colorText: Colors.white,
    );
  }

  /// Fallback plans for when RevenueCat is not available (testing/development)
  List<Map<String, String>> get fallbackPlans => [
    {
      'title': AppConstants.monthly.tr,
      'price': '\$23.99',
      'save': '',
    },
    {
      'title': AppConstants.quarterly.tr,
      'price': '\$66.60',
      'save': '${AppConstants.save.tr} 21%',
    },
    {
      'title': AppConstants.yearly.tr,
      'price': '\$199.99',
      'save': '${AppConstants.save.tr} 35%',
    },
  ];
}