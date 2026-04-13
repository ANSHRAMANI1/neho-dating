import 'dart:convert';
import 'dart:developer';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/UI/screens/voice_call_flow/api_services.dart';
import 'package:neho_app/UI/screens/voice_call_flow/call_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Global flags for notification handling
bool isMainAppRunning = false;
bool hasProcessedNotificationInForeground = false;
String? lastProcessedNotificationId;

/// Notification Service - Handles all AwesomeNotifications logic
class NotificationService {
  static final NotificationService instance = NotificationService._();
  NotificationService._();

  /// Setup notification listeners
  void setupListeners() {
    log('🔔 Setting up AwesomeNotifications listeners...');
    AwesomeNotifications().setListeners(
      onActionReceivedMethod: onNotificationActionReceived,
      onNotificationCreatedMethod: onNotificationCreated,
      onNotificationDisplayedMethod: onNotificationDisplayed,
      onDismissActionReceivedMethod: onDismissActionReceived,
    );
    log('✅ AwesomeNotifications listeners configured');
  }

  /// Handle notification action (tap, button press)
  @pragma('vm:entry-point')
  static Future<void> onNotificationActionReceived(ReceivedAction receivedAction) async {
    log("🔔🔔🔔 onNotificationActionReceived CALLED 🔔🔔🔔");
    log("🔔 Button: ${receivedAction.buttonKeyPressed}");
    log("🔔 Payload: ${receivedAction.payload}");
    log("🔔 Payload keys: ${receivedAction.payload?.keys.toList()}");
    log("🔔 isMainAppRunning: $isMainAppRunning");

    // Prevent duplicate processing
    final notificationId = "${receivedAction.payload?['conversationId']}_${receivedAction.buttonKeyPressed}";
    if (lastProcessedNotificationId == notificationId) {
      log("🚫 Duplicate notification detected - ignoring");
      return;
    }
    lastProcessedNotificationId = notificationId;
    log("✅ Processing notification: $notificationId");

    // Handle incoming call notification
    if (receivedAction.payload?['type'] == 'incoming_call') {
      log("📞 Handling incoming call notification");
      await handleIncomingCallAction(receivedAction);
    } 
    // Handle missed call notification (navigate to chat)
    else if (receivedAction.payload?['redirection_type'] == 'chat') {
      log("💬💬💬 Handling missed call notification - navigating to chat 💬💬💬");
      await handleMissedCallAction(receivedAction);
    } else {
      log("⚠️ Unknown notification type");
      log("⚠️ Payload: ${receivedAction.payload}");
    }
  }

  /// Handle incoming call notification actions (Accept/Reject/Tap)
  static Future<void> handleIncomingCallAction(ReceivedAction receivedAction) async {
    try {
      await Future.delayed(Duration(milliseconds: 500));

      final prefs = await SharedPreferences.getInstance();

      // Construct invite data from payload
      final inviteData = {
        'type': 'call_invite',
        'call_id': receivedAction.payload!['call_id'] ?? receivedAction.payload!['channel_name'],
        'caller_id': receivedAction.payload!['caller_id'],
        'caller_name': receivedAction.payload!['caller_name'],
        'caller_image': receivedAction.payload!['caller_image'],
        'call_type': receivedAction.payload!['call_type'],
        'channel_name': receivedAction.payload!['channel_name'],
        'rtc_token': receivedAction.payload!['token'],
      };

      // If in background isolate, save to SharedPreferences
      if (!isMainAppRunning) {
        log("🚫 Background Isolate detected");
        log("🚀 ActionType.Default will launch the app");

        if (receivedAction.buttonKeyPressed == 'ACCEPT' || receivedAction.buttonKeyPressed == '') {
          await prefs.setString('pending_call_data', jsonEncode(inviteData));
          log("💾 Saved pending call data for cold start");
        }

        return;
      }

      log("✅ Main App IS Running - Processing in foreground");

      // Set flag to prevent duplicate processing
      hasProcessedNotificationInForeground = true;

      // Ensure ApiService is ready
      if (!Get.isRegistered<ApiService>()) {
        log("⚠️ ApiService not found, initializing...");
        Get.put(ApiService());
      }

      // Find or create CallController
      CallController callController;
      try {
        callController = Get.find<CallController>();
        log("✅ CallController found");
      } catch (e) {
        log("⚠️ CallController not found, creating new instance...");
        callController = Get.put(CallController(), permanent: true);
      }

      // Handle button press
      if (receivedAction.buttonKeyPressed == 'ACCEPT') {
        log("✅ Processing ACCEPT");
        try {
          callController.handleRTMMessage(
            inviteData,
            receivedAction.payload!['caller_id']!,
            fromColdStart: true,
          );
          await Future.delayed(Duration(milliseconds: 300));
          
          // Use Get.context
          if (Get.context != null) {
            await callController.acceptIncomingCall(Get.context!);
            log("✅ ACCEPT completed");
          } else {
            log("❌ Get.context is null, cannot accept call");
          }
        } catch (e, stackTrace) {
          log("❌ ACCEPT error: $e");
          log(stackTrace.toString());
        }
      } else if (receivedAction.buttonKeyPressed == 'REJECT') {
        log("❌ Processing REJECT");
        callController.handleRTMMessage(
          inviteData,
          receivedAction.payload!['caller_id']!,
          fromColdStart: true,
        );
        await Future.delayed(Duration(milliseconds: 100));
        await callController.rejectIncomingCall();
        log("✅ REJECT completed");
      } else {
        // Tap on notification body
        log("📱 Notification body tapped");
        callController.handleRTMMessage(
          inviteData,
          receivedAction.payload!['caller_id']!,
          fromColdStart: false,
        );
      }
    } catch (e, stackTrace) {
      log("❌ Action error: $e");
      log(stackTrace.toString());
    }
  }

  /// Handle missed call notification tap (navigate to chat)
  static Future<void> handleMissedCallAction(ReceivedAction receivedAction) async {
    try {
      log("💬💬💬 MISSED CALL NOTIFICATION TAPPED 💬💬💬");
      log("💬 Full payload: ${receivedAction.payload}");
      log("💬 Payload keys: ${receivedAction.payload?.keys.toList()}");
      
      final conversationId = receivedAction.payload?['conversationId'];
      log("💬 Extracted conversationId: $conversationId");
      log("💬 conversationId type: ${conversationId.runtimeType}");
      log("💬 conversationId isEmpty: ${conversationId?.isEmpty}");
      
      if (conversationId != null && conversationId.isNotEmpty) {
        log("💬 ✅ ConversationId is valid, proceeding...");
        log("💬 isMainAppRunning: $isMainAppRunning");
        
        // Wait for app to be ready if needed
        if (!isMainAppRunning) {
          log("⏳ Waiting for app to initialize...");
          await Future.delayed(Duration(seconds: 2));
          log("✅ Wait complete");
        }
        
        log("💬 Checking Get.context availability...");
        if (Get.context == null) {
          log("❌ Get.context is NULL! Waiting 1 more second...");
          await Future.delayed(Duration(seconds: 1));
        }
        
        if (Get.context != null) {
          log("✅ Get.context is available");
        } else {
          log("❌ Get.context is STILL NULL after wait");
        }
        
        // Fetch conversation details from API
        try {
          log("💬 Step 1: Finding UserAuthenticationAPIProvider...");
          final authRepo = UserAuthenticationAPIRepository(
            userAuthenticationApiProvider: Get.find()
          );
          log("✅ UserAuthenticationAPIRepository created");

          log("💬 Step 2: Calling getUserConversation API...");
          final conversationDetails = await authRepo.getUserConversation(
            context: Get.context!,
            conversationId: conversationId,
          );
          log("✅ API call completed");
          
          if (conversationDetails != null) {
            log("✅ Conversation details fetched successfully");
            log("💬 Conversation data: ${conversationDetails.toString()}");
            
            log("💬 Step 3: Navigating to chat screen...");
            // Navigate with conversation object
            final result = Get.toNamed(
              RoutesConstants.chatScreen,
              arguments: {
                'conversationId': conversationId,
                'object': conversationDetails,
              },
            );
            log("✅ Navigation called, result: $result");
            log("✅✅✅ SUCCESSFULLY NAVIGATED TO CHAT SCREEN ✅✅✅");
          } else {
            log("⚠️ conversationDetails is NULL, navigating with ID only");
            Get.toNamed(
              RoutesConstants.chatScreen,
              arguments: {'conversationId': conversationId},
            );
            log("✅ Navigated with ID only");
          }
        } catch (apiError, stackTrace) {
          log("❌ API error: $apiError");
          log("❌ Stack trace: $stackTrace");
          // Fallback
          log("💬 Attempting fallback navigation...");
          Get.toNamed(
            RoutesConstants.chatScreen,
            arguments: {'conversationId': conversationId},
          );
          log("✅ Fallback navigation completed");
        }
      } else {
        log("❌❌❌ NO CONVERSATION IN PAYLOAD ❌❌❌");
        log("❌ conversationId value: $conversationId");
        log("❌ Full payload again: ${receivedAction.payload}");
      }
    } catch (e, stackTrace) {
      log("❌❌❌ CRITICAL ERROR IN handleMissedCallAction ❌❌❌");
      log("❌ Error: $e");
      log("❌ Stack trace: $stackTrace");
    }
  }

  /// Notification created callback
  @pragma('vm:entry-point')
  static Future<void> onNotificationCreated(ReceivedNotification notification) async {
    log("📨 Created: ${notification.id}");
  }

  /// Notification displayed callback
  @pragma('vm:entry-point')
  static Future<void> onNotificationDisplayed(ReceivedNotification notification) async {
    log("📱 Displayed: ${notification.id}");
  }

  /// Notification dismissed callback
  @pragma('vm:entry-point')
  static Future<void> onDismissActionReceived(ReceivedAction receivedAction) async {
    log("❌ Dismissed: ${receivedAction.id}");
  }
}
