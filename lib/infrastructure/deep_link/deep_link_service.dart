import 'dart:developer';
import 'package:app_links/app_links.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/UI/screens/voice_call_flow/call_controller.dart';
import 'package:neho_app/infrastructure/models/call_models.dart';

class DeepLinkService extends GetxService {
  late AppLinks appLinks;
  Map<String, dynamic>? pendingCallData;
  Future<DeepLinkService> init() async {
    appLinks = AppLinks();

    // Handle deep link when app is already running
    appLinks.uriLinkStream.listen((Uri? uri) {
      if (uri != null) {
        handleDeepLink(uri);
      }
    }, onError: (err) {
      log('Deep Link Error: $err');
    });

    // Handle deep link when app is opened from terminated state
    try {
      final initialUri = await appLinks.getInitialLink();
      if (initialUri != null) {
        if (initialUri.host == 'incoming_call') {
          log("🔔 Storing initial incoming call link: $initialUri");
          pendingCallData = initialUri.queryParameters;
        } else {
          // Add a small delay to ensure app is fully initialized
          Future.delayed(const Duration(milliseconds: 500), () {
            handleDeepLink(initialUri);
          });
        }
      }
    } catch (e) {
      log('Error getting initial link: $e');
    }

    return this;
  }

  void handleDeepLink(Uri uri) {
    log('Deep Link Received: $uri');
    log('Host: ${uri.host}');

    // ✅ Handle Incoming Call (Host-based)
    if (uri.host == 'incoming_call') {
      _processIncomingCall(uri.queryParameters);
      return;
    }

    final segments = uri.pathSegments;
    if (segments.isEmpty) return;

    final route = segments[0];

    switch (route) {
      case 'profile':
        if (segments.length > 1) {
          final userId = segments[1];
          log('Navigating to profile: 00 $userId');
          Future.delayed(Duration(seconds: 4),(){
            Get.toNamed(RoutesConstants.otherUserProfile,arguments: {"profileUserId" : userId});
          });
        }
        break;
      default:
        log('Unknown route: $route');
    }
  }

  // ===== PUBLIC METHOD: Check for pending call =====
  void checkPendingCall() {
    if (pendingCallData != null) {
      log('🔔 Processing pending call data from cold start...');
      _processIncomingCall(pendingCallData!);
      pendingCallData = null;
    }
  }

  void _processIncomingCall(Map<String, dynamic> params) {
    try {
      log('📞 Processing Incoming Call Data: $params');

      final callController = Get.put(CallController(), permanent: true);

      callController.receiveIncomingCall(
        callId: params['call_id'] ?? params['channel_name'] ?? '',
        callerId: params['caller_id'] ?? '',
        callerName: params['caller_name'] ?? 'Unknown',
        callerImage: params['caller_image'] ?? '',
        callType: params['call_type'] == 'video' ? CallType.video : CallType.audio,
        channelName: params['channel_name'] ?? '',
        token: params['token'] ?? '',
      );
    } catch (e) {
      log('❌ Deep Link Call Error: $e');
    }
  }
}