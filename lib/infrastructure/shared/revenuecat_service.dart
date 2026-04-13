import 'dart:developer';
import 'dart:io';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

/// RevenueCat service for managing subscriptions and in-app purchases.
/// This is a singleton service that handles all RevenueCat operations.
class RevenueCatService {
  RevenueCatService._();
  static final RevenueCatService instance = RevenueCatService._();

  bool _isInitialized = false;
  CustomerInfo? _customerInfo;
  Offerings? _offerings;

  /// Entitlement ID for premium access - update this to match your RevenueCat configuration
  static const String premiumEntitlementId = 'Subscription';
  
  static const String weeklyProductId = 'neho_weekly';
  static const String monthlyProductId = 'neho_monthly';
  static const String yearlyProductId = 'neho_yearly';
  
  static const String offeringId = 'new_offer';
  static const String cosmicBoostOfferingId = 'cosmic_boost';
  static const String complimentBoostOfferingId = 'compliment_boost';
  
  static const String boostProfileId = 'boost_profile';
  static const String boost5ProductId = 'boost-5';
  static const String boost15ProductId = 'boost-15';
  static const String boost30ProductId = 'boost-30';

  /// Initialize RevenueCat with the API key from .env file
  Future<void> init() async {
    if (_isInitialized) return;

    try {
      // Get platform-specific API key
      String? apiKey;
      
      if (Platform.isAndroid) {
        apiKey = dotenv.env['REVENUECAT_ANDROID_API_KEY'];
        log("User api key data ===> $apiKey");
      } else if (Platform.isIOS) {
        apiKey = dotenv.env['REVENUECAT_IOS_API_KEY'];
      }
      
      // Fallback to generic key if platform-specific not found
      if (apiKey == null || apiKey.isEmpty || apiKey.startsWith('YOUR_')) {
        apiKey = dotenv.env['REVENUECAT_API_KEY'];
      }
      
      if (apiKey == null || apiKey.isEmpty) {
        log('RevenueCat: API key not found in .env file');
        return;
      }

      log('RevenueCat: Initializing with API key: ${apiKey.substring(0, 10)}...');
      
      final configuration = PurchasesConfiguration(apiKey);
      await Purchases.configure(configuration);
      
      _isInitialized = true;
      log('RevenueCat: Initialized successfully');

      // Fetch initial customer info
      await refreshCustomerInfo();
      
      // Listen for customer info updates
      Purchases.addCustomerInfoUpdateListener((customerInfo) {
        _customerInfo = customerInfo;
        log('RevenueCat: Customer info updated');
      });
    } catch (e) {
      log('RevenueCat: Initialization failed - $e');
    }
  }

  /// Check if RevenueCat is initialized
  bool get isInitialized => _isInitialized;

  /// Refresh and get current customer info
  Future<CustomerInfo?> refreshCustomerInfo() async {
    if (!_isInitialized) return null;
    
    try {
      _customerInfo = await Purchases.getCustomerInfo();
      return _customerInfo;
    } catch (e) {
      log('RevenueCat: Failed to get customer info - $e');
      return null;
    }
  }

  /// Get cached customer info
  CustomerInfo? get customerInfo => _customerInfo;

  /// Check if user has active premium subscription
  bool get isPremium {
    if (_customerInfo == null) return false;
    return _customerInfo!.entitlements.active.containsKey(premiumEntitlementId);
  }

  /// Get available offerings (subscription packages)
  Future<Offerings?> getOfferings() async {
    if (!_isInitialized) return null;

    try {
      _offerings = await Purchases.getOfferings();
      
      // Try to get our specific offering first


      
      log('RevenueCat: Fetched offerings - ${_offerings?.current?.identifier}');
      return _offerings;
    } catch (e) {
      log('RevenueCat: Failed to get offerings - $e');
      return null;
    }
  }
  
  /// Get offering by specific ID
  Offering? getOfferingById(String id) {
    return _offerings?.getOffering(id);
  }
  
  /// Get our specific offering
  Offering? get nehoOffering {
    return _offerings?.getOffering(offeringId);
  }

  /// Get cached offerings
  Offerings? get offerings => _offerings;

  /// Get available packages from current offering
  List<Package> get availablePackages {
    return _offerings?.current?.availablePackages ?? [];
  }

  /// Get products by identifiers
  Future<List<StoreProduct>> getProducts(List<String> productIdentifiers) async {
    if (!_isInitialized) return [];

    try {
      final products = await Purchases.getProducts(productIdentifiers);
      log('RevenueCat: Fetched ${products.length} products');
      return products;
    } catch (e) {
      log('RevenueCat: Failed to get products - $e');
      return [];
    }
  }

  /// Purchase a package
  Future<PurchaseResult> purchasePackage(Package package, {String? expectedEntitlementId}) async {
    if (!_isInitialized) {
      return PurchaseResult(
        success: false,
        message: 'RevenueCat not initialized',
      );
    }

    try {
      log('RevenueCat: Attempting to purchase package: ${package.identifier}');
      log('RevenueCat: Store Product ID: ${package.storeProduct.identifier}');
      
      final customerInfo = await Purchases.purchasePackage(package);
      _customerInfo = customerInfo;

      // If expectedEntitlementId is provided, check for it.
      // Otherwise, assume success if no error was thrown.
      if (expectedEntitlementId != null) {
        if (customerInfo.entitlements.active.containsKey(expectedEntitlementId)) {
          return PurchaseResult(
            success: true,
            message: 'Purchase successful',
            customerInfo: customerInfo,
          );
        } else {
          return PurchaseResult(
            success: false,
            message: 'Purchase completed but entitlement not found',
            customerInfo: customerInfo,
          );
        }
      }

      return PurchaseResult(
        success: true,
        message: 'Purchase successful',
        customerInfo: customerInfo,
      );
    } on PurchasesErrorCode catch (e) {
      return _handlePurchaseError(e);
    } catch (e) {
      log('RevenueCat: Purchase failed - $e');
      return PurchaseResult(
        success: false,
        message: 'Purchase failed: ${e.toString()}',
      );
    }
  }

  /// Purchase a store product directly
  Future<PurchaseResult> purchaseProduct(StoreProduct product, {String? expectedEntitlementId}) async {
    if (!_isInitialized) {
      return PurchaseResult(
        success: false,
        message: 'RevenueCat not initialized',
      );
    }

    try {
      log('RevenueCat: Attempting to purchase product: ${product.identifier}');
      
      final customerInfo = await Purchases.purchaseStoreProduct(product);
      _customerInfo = customerInfo;

      if (expectedEntitlementId != null) {
        if (customerInfo.entitlements.active.containsKey(expectedEntitlementId)) {
          return PurchaseResult(
            success: true,
            message: 'Purchase successful',
            customerInfo: customerInfo,
          );
        } else {
          return PurchaseResult(
            success: false,
            message: 'Purchase completed but entitlement not found',
            customerInfo: customerInfo,
          );
        }
      }

      return PurchaseResult(
        success: true,
        message: 'Purchase successful',
        customerInfo: customerInfo,
      );
    } on PurchasesErrorCode catch (e) {
      return _handlePurchaseError(e);
    } catch (e) {
      log('RevenueCat: Purchase failed - $e');
      return PurchaseResult(
        success: false,
        message: 'Purchase failed: ${e.toString()}',
      );
    }
  }

  /// Restore previous purchases
  Future<PurchaseResult> restorePurchases() async {
    if (!_isInitialized) {
      return PurchaseResult(
        success: false,
        message: 'RevenueCat not initialized',
      );
    }

    try {
      final customerInfo = await Purchases.restorePurchases();
      _customerInfo = customerInfo;

      if (customerInfo.entitlements.active.containsKey(premiumEntitlementId)) {
        return PurchaseResult(
          success: true,
          message: 'Purchases restored successfully',
          customerInfo: customerInfo,
        );
      } else {
        return PurchaseResult(
          success: false,
          message: 'No active subscriptions found',
          customerInfo: customerInfo,
        );
      }
    } catch (e) {
      log('RevenueCat: Restore failed - $e');
      return PurchaseResult(
        success: false,
        message: 'Restore failed: ${e.toString()}',
      );
    }
  }

  /// Identify user with their app user ID (for linking purchases to user accounts)
  Future<void> identifyUser(String userId) async {
    if (!_isInitialized) return;

    try {
      await Purchases.logIn(userId);
      await refreshCustomerInfo();
      log('RevenueCat: User identified - $userId');
    } catch (e) {
      log('RevenueCat: Failed to identify user - $e');
    }
  }

  /// Log out current user
  Future<void> logOut() async {
    if (!_isInitialized) return;

    try {
      await Purchases.logOut();
      await refreshCustomerInfo();
      log('RevenueCat: User logged out');
    } catch (e) {
      log('RevenueCat: Failed to log out - $e');
    }
  }

  /// Handle purchase errors
  PurchaseResult _handlePurchaseError(PurchasesErrorCode errorCode) {
    String message;
    bool userCancelled = false;

    switch (errorCode) {
      case PurchasesErrorCode.purchaseCancelledError:
        message = 'Purchase was cancelled';
        userCancelled = true;
        break;
      case PurchasesErrorCode.productAlreadyPurchasedError:
        message = 'You already own this product';
        break;
      case PurchasesErrorCode.purchaseNotAllowedError:
        message = 'Purchases are not allowed on this device';
        break;
      case PurchasesErrorCode.paymentPendingError:
        message = 'Payment is pending';
        break;
      case PurchasesErrorCode.networkError:
        message = 'Network error. Please check your connection';
        break;
      default:
        message = 'Purchase failed. Please try again';
    }

    log('RevenueCat: Purchase error - $errorCode');
    return PurchaseResult(
      success: false,
      message: message,
      userCancelled: userCancelled,
    );
  }
}

/// Result class for purchase operations
class PurchaseResult {
  final bool success;
  final String message;
  final CustomerInfo? customerInfo;
  final bool userCancelled;

  PurchaseResult({
    required this.success,
    required this.message,
    this.customerInfo,
    this.userCancelled = false,
  });
}
