import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/call_models.dart';
import 'package:neho_app/UI/screens/voice_call_flow/call_controller.dart';

/// FCM Service - Handles all Firebase Cloud Messaging logic
class FCMService {
  static final FCMService instance = FCMService._();
  FCMService._();

  /// Initialize FCM with background and foreground handlers
  Future<void> initialize() async {
    try {
      log("🚀 FCM Service initialization started");
      
      // Set background message handler
      FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

      final messaging = FirebaseMessaging.instance;

      // Request permissions
      NotificationSettings settings = await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
        criticalAlert: true,
      );

      log('✅ FCM Permission: ${settings.authorizationStatus}');

      // Get FCM token
      String? token = await messaging.getToken();
      log('✅ FCM Device Token: $token');

      // Setup foreground message handler
      _setupForegroundHandler();

      // Handle initial message (app opened from notification)
      _handleInitialMessage();

      // Handle notification tap when app is in background
      _setupMessageOpenedHandler();

      log("✅ FCM Service initialized successfully");
    } catch (e, stack) {
      log("❌ FCM initialization error: $e");
      log(stack.toString());
    }
  }

  /// Setup foreground message handler
  void _setupForegroundHandler() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      log('📨 FOREGROUND MESSAGE');
      log('📨 Data: ${message.data}');

      await Future.delayed(Duration(milliseconds: 100));
      await AwesomeNotifications().dismissAllNotifications();

      final callData = extractCallData(message);
      
      log('🔍 DEBUG: Extracted callData: $callData');
      if (callData != null) {
        log('🔍 DEBUG: redirection_type = ${callData['redirection_type']}');
      }

      // Handle incoming call
      if (callData != null && callData['redirection_type'] == 'incoming_call') {
        await _handleIncomingCall(callData);
      }
      
      log('🔍 DEBUG: After incoming_call check, checking for call_ended...');
      
      // Handle call ended
      if (callData != null && callData['redirection_type'] == 'call_ended') {
        await _handleCallEnded(message, callData);
      }
      
      // Handle call rejection
      if (callData != null && callData['redirection_type'] == 'call_reject') {
        await _handleCallRejected(message, callData);
      }
    });
  }

  /// Handle incoming call in foreground
  Future<void> _handleIncomingCall(Map<String, dynamic> callData) async {
    try {
      log('📲 Showing Incoming Call Screen (Foreground)');
      final callController = Get.find<CallController>();
      await callController.receiveIncomingCall(
        callId: callData['call_id'] ?? callData['channel_name'],
        callerId: callData['caller_id'],
        callerName: callData['caller_name'],
        callerImage: callData['caller_image'],
        callType: callData['call_type'] == 'video' ? CallType.video : CallType.audio,
        channelName: callData['channel_name'],
        token: callData['token'],
      );
    } catch (e) {
      log('❌ Foreground Call Error: $e');
      await showIncomingCallNotification(callData);
    }
  }

  /// Handle call ended in foreground
  Future<void> _handleCallEnded(RemoteMessage message, Map<String, dynamic> callData) async {
    log("📴 FOREGROUND: Call ended notification received");
    log("📴 Call data: $callData");
    
    // Immediately dismiss any FCM notifications
    await AwesomeNotifications().dismissAllNotifications();

    try {
      final callController = Get.find<CallController>();
      final currentStatus = callController.callStatus.value;

      log("📴 Current call status: $currentStatus");

      // Check if there's any call in progress (including ringing)
      if (currentStatus == CallStatus.idle) {
        log('📴 No call in progress, showing missed call notification');
        await _createMissedCallNotification(message);
        return;
      }

      // ✅ CRITICAL: Only show missed call notification if call was RINGING (not answered)
      // Don't show it if call was CONNECTED (successfully answered)
      final wasMissed = (currentStatus == CallStatus.ringing || currentStatus == CallStatus.initiating);
      
      log("📴 Processing call end... Current status: $currentStatus");
      log("📴 Was call missed (not answered)? $wasMissed");
      
      await AwesomeNotifications().dismissAllNotifications();

      // End call immediately
      await callController.endCall();
      
      // Only show missed call notification if call was actually missed
      if (wasMissed) {
        log('✅ Call was missed (not answered), showing notification');
        await _createMissedCallNotification(message);
      } else {
        log('✅ Call was answered and ended normally, NOT showing missed call notification');
      }
    } catch (e) {
      log("❌ No active call controller: $e");
      // If no call controller, assume it was missed
      await _createMissedCallNotification(message);
    }
  }

  /// Handle call rejection in foreground
  Future<void> _handleCallRejected(RemoteMessage message, Map<String, dynamic> callData) async {
    log("❌ FOREGROUND: Call rejection received");
    log("❌ Call data: $callData");
    
    // Dismiss any notifications
    await AwesomeNotifications().dismissAllNotifications();

    try {
      final callController = Get.find<CallController>();
      final callId = message.data['call_id'];
      
      log("❌ Processing call rejection for call_id: $callId");
      log("❌ Current call_id: ${callController.currentCallId}");
      
      // Only process if it's for the current call
      if (callId == callController.currentCallId) {
        log("❌ Call IDs match - ending call");
        callController.handleCallRejected({'call_id': callId});
      } else {
        log("⚠️ Call ID mismatch - ignoring rejection");
      }
    } catch (e) {
      log("❌ No active call controller: $e");
    }
  }

  /// Create missed call notification
  Future<void> _createMissedCallNotification(RemoteMessage message) async {
    final callerName = message.data["caller_name"] ?? 'Unknown';
    final conversationId = message.data["call_id"] ?? '';
    final callType = message.data["call_type"] ?? 'audio';
    
    log('🔔 FOREGROUND: Creating missed call notification');
    log('🔔 conversationId: $conversationId');
    log('🔔 callerName: $callerName');
    log('🔔 callType: $callType');
    
    final notificationTitle = callType == 'video' 
        ? "Missed Video Call 📹"
        : "Missed Call 📲";
    final notificationBody = callType == 'video'
        ? 'You missed a video call from $callerName'
        : 'You missed a call from $callerName';
    
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
        channelKey: 'missed_call_channel',
        title: notificationTitle,
        body: notificationBody,
        notificationLayout: NotificationLayout.Default,
        category: NotificationCategory.MissedCall,
        actionType: ActionType.Default, // ✅ Makes notification tappable
        payload: {
          'redirection_type': 'chat',
          'conversationId': conversationId,
        },
        wakeUpScreen: true,
      ),
    );
    log('✅ FOREGROUND: Missed call notification created');
  }

  /// Handle initial message when app is opened from notification
  Future<void> _handleInitialMessage() async {
    final messaging = FirebaseMessaging.instance;
    RemoteMessage? initialMessage = await messaging.getInitialMessage();
    
    if (initialMessage != null) {
      log('🚀 App opened from notification');

      final callData = extractCallData(initialMessage);

      if (callData != null && callData['redirection_type'] == 'incoming_call') {
        Future.delayed(Duration(seconds: 2), () {
          handleNotificationTap(callData);
        });
      }
    }
  }

  /// Setup handler for when notification is tapped (app in background)
  void _setupMessageOpenedHandler() {
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      log('📱📱📱 FCM NOTIFICATION TAPPED 📱📱📱');
      log('📱 Message data: ${message.data}');
      
      final redirectionType = message.data['redirection_type'];
      log('📱 Redirection type: $redirectionType');
      
      if (redirectionType == 'call_ended') {
        log('💬💬💬 MISSED CALL NOTIFICATION - NAVIGATING TO CHAT 💬💬💬');
        // Missed call notification tapped - navigate to chat
        handleMissedCallTap(message);
      } else if (redirectionType == 'incoming_call') {
        log('📞 INCOMING CALL NOTIFICATION TAPPED');
        // Handle incoming call tap
        final callData = extractCallData(message);
        if (callData != null) {
          handleNotificationTap(callData);
        }
      } else {
        log('⚠️ Unknown redirection type: $redirectionType');
      }
    });
  }

  /// Handle missed call notification tap
  Future<void> handleMissedCallTap(RemoteMessage message) async {
    log('💬💬💬 _handleMissedCallTap CALLED 💬💬💬');
    final conversationId = message.data['call_id'];
    log('💬 Extracted conversationId: $conversationId');
    
    if (conversationId != null && conversationId.isNotEmpty) {
      log('💬 ✅ ConversationId is valid: $conversationId');
      log('💬 Navigating to chat...');
      
      try {
        log('💬 Step 1: Creating UserAuthenticationAPIRepository...');
        final authRepo = UserAuthenticationAPIRepository(
          userAuthenticationApiProvider: Get.find()
        );
        log('✅ Repository created');
        
        log('💬 Step 2: Fetching conversation details...');
        final conversationDetails = await authRepo.getUserConversation(
          context: Get.context!,
          conversationId: conversationId,
        );
        log('✅ API call completed');
        
        if (conversationDetails != null) {
          log('✅ Conversation details fetched successfully');
          log('💬 Step 3: Navigating to chat screen with full object...');
          Get.toNamed(
            RoutesConstants.chatScreen,
            arguments: {
              'conversationId': conversationId,
              'object': conversationDetails,
            },
          );
          log('✅✅✅ SUCCESSFULLY NAVIGATED TO CHAT SCREEN ✅✅✅');
        } else {
          log('⚠️ conversationDetails is NULL, navigating with ID only');
          Get.toNamed(
            RoutesConstants.chatScreen,
            arguments: {'conversationId': conversationId},
          );
          log('✅ Navigated with ID only');
        }
      } catch (e, stackTrace) {
        log('❌ Error fetching conversation: $e');
        log('❌ Stack trace: $stackTrace');
        log('💬 Attempting fallback navigation...');
        Get.toNamed(
          RoutesConstants.chatScreen,
          arguments: {'conversationId': conversationId},
        );
        log('✅ Fallback navigation completed');
      }
    } else {
      log('❌❌❌ NO VALID CONVERSATIONID ❌❌❌');
      log('❌ conversationId value: $conversationId');
      log('❌ Full message.data: ${message.data}');
    }
  }

  /// Handle notification tap - navigate to call screen
  void handleNotificationTap(Map<String, dynamic> data) async {
    try {
      log("🔔 Notification tap");
      final callController = Get.find<CallController>();
      
      final inviteData = {
        'type': 'call_invite',
        'call_id': data['call_id'] ?? data['channel_name'],
        'caller_id': data['caller_id'] ?? '',
        'caller_name': data['caller_name'] ?? 'Unknown',
        'caller_image': data['caller_image'] ?? '',
        'call_type': data['call_type'] ?? 'audio',
        'channel_name': data['channel_name'] ?? '',
        'rtc_token': data['token'] ?? '',
      };
      
      callController.handleRTMMessage(
        inviteData,
        data['caller_id'] ?? '',
        fromColdStart: true,
      );
    } catch (e, stackTrace) {
      log("❌ Handle tap error: $e");
      log(stackTrace.toString());
    }
  }

  /// Extract and decode call data from FCM message
  Map<String, dynamic>? extractCallData(RemoteMessage message) {
    try {
      Map<String, dynamic>? data;

      if (message.data.containsKey('data')) {
        final dataField = message.data['data'];
        if (dataField is Map) {
          data = Map<String, dynamic>.from(dataField);
        } else if (dataField is String) {
          data = Map<String, dynamic>.from(jsonDecode(dataField));
        }
      } else {
        data = Map<String, dynamic>.from(message.data);
      }

      if (data == null) return null;

      final redirectionType = data['redirection_type'];
      final redirectionId = data['redirection_id'];

      log("📦 Redirection Type: $redirectionType");
      log("📦 Redirection ID (length): ${redirectionId?.toString().length}");

      if (redirectionType == 'incoming_call' && redirectionId != null) {
        try {
          // Decode from base64
          final base64String = redirectionId.toString();
          final decodedBytes = base64Decode(base64String);
          final decodedString = utf8.decode(decodedBytes);
          final decodedMap = jsonDecode(decodedString);

          log("✅ Decoded successfully");
          log("✅ Token length: ${decodedMap['token']?.toString().length}");
          log("✅ Channel: ${decodedMap['channel_name']}");

          return {
            'redirection_type': redirectionType,
            'caller_id': decodedMap['caller_id'] ?? '',
            'caller_name': decodedMap['caller_name'] ?? 'Unknown',
            'caller_image': decodedMap['caller_image'] ?? '',
            'call_type': decodedMap['call_type'] ?? 'audio',
            'channel_name': decodedMap['channel_name'] ?? '',
            'token': decodedMap['token'] ?? '',
          };
        } catch (e, stackTrace) {
          log("❌ Decode error: $e");
          log("Stack: $stackTrace");
          return null;
        }
      }

      return {
        'redirection_type': redirectionType,
        'redirection_id': redirectionId,
      };
    } catch (e, stackTrace) {
      log("❌ Extract data error: $e");
      log("Stack: $stackTrace");
      return null;
    }
  }

  /// Show incoming call notification
  Future<void> showIncomingCallNotification(Map<String, dynamic> data) async {
    try {
      log("📞 CREATING NOTIFICATION");
      log("📞 Data: $data");

      final callerName = data['caller_name'] ?? 'Unknown';
      final callType = data['call_type'] ?? 'audio';
      final callerId = data['call_id'] ?? '';
      final callerImage = data['caller_image'] ?? '';
      final channelName = data['channel_name'] ?? '';
      final token = data['token'] ?? '';

      if (channelName.isEmpty || token.isEmpty) {
        log("❌ Missing channel or token");
        return;
      }

      final deepLinkUrl = _createCallDeepLink(
        callerId: callerId,
        callerName: callerName,
        callerImage: callerImage,
        callType: callType,
        channelName: channelName,
        token: token,
      );

      log("🔗 Deep link: $deepLinkUrl");

      final notificationId = DateTime.now().millisecondsSinceEpoch.remainder(100000);

      await AwesomeNotifications().createNotification(
        content: NotificationContent(
          id: notificationId,
          channelKey: 'call_channel',
          title: '${callType.toString().toUpperCase()} CALL',
          body: 'Incoming call from $callerName',
          category: NotificationCategory.Call,
          wakeUpScreen: true,
          fullScreenIntent: true,
          autoDismissible: false,
          backgroundColor: Colors.green,
          actionType: ActionType.Default,
          payload: {
            'type': 'incoming_call',
            'call_id': data['call_id'] ?? channelName,
            'call_type': callType,
            'caller_id': callerId,
            'caller_name': callerName,
            'caller_image': callerImage,
            'channel_name': channelName,
            'token': token,
            'deep_link': deepLinkUrl,
          },
        ),
        actionButtons: [
          NotificationActionButton(
            key: 'ACCEPT',
            label: 'Accept',
            color: Colors.green,
            autoDismissible: true,
            actionType: ActionType.Default,
          ),
          NotificationActionButton(
            key: 'REJECT',
            label: 'Reject',
            color: Colors.red,
            autoDismissible: true,
            actionType: ActionType.Default,
          ),
        ],
      );

      log("✅ Notification created: $notificationId");
    } catch (e, stackTrace) {
      log("❌ Notification error: $e");
      log("Stack: $stackTrace");
    }
  }

  /// Create deep link URL for call
  String _createCallDeepLink({
    required String callerId,
    required String callerName,
    required String callerImage,
    required String callType,
    required String channelName,
    required String token,
  }) {
    final encodedCallerId = Uri.encodeComponent(callerId);
    final encodedCallerName = Uri.encodeComponent(callerName);
    final encodedCallerImage = Uri.encodeComponent(callerImage);
    final encodedChannelName = Uri.encodeComponent(channelName);
    final encodedToken = Uri.encodeComponent(token);

    return 'nehoapp://incoming_call?'
        'caller_id=$encodedCallerId&'
        'caller_name=$encodedCallerName&'
        'caller_image=$encodedCallerImage&'
        'call_type=$callType&'
        'channel_name=$encodedChannelName&'
        'token=$encodedToken';
  }
}

/// Background message handler (must be top-level function)
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: Platform.isAndroid
          ? "AIzaSyC6g6P57l0K-BeCdM7XBHaZNN_rkNVLu0k"
          : "AIzaSyDdCspiBiOYNbILRSwxiJBNbA1iblmvKms",
      appId: Platform.isAndroid
          ? "1:652488492256:android:ffc3286395e8ce0260bc85"
          : "1:652488492256:ios:0a9393ffdae61d7960bc85",
      messagingSenderId: "652488492256",
      projectId: "neho-dating",
      storageBucket: "neho-dating.firebasestorage.app",
    ),
  );

  // Initialize AwesomeNotifications for background handler
  await AwesomeNotifications().initialize(
    null,
    [
      NotificationChannel(
        channelKey: 'call_channel',
        channelName: 'Call Notifications',
        channelDescription: 'Notification channel for calls',
        importance: NotificationImportance.Max,
        defaultColor: Color(0xFF9D50DD),
        ledColor: Colors.white,
        playSound: false,
        enableVibration: false,
      ),
      NotificationChannel(
        channelKey: 'missed_call_channel',
        channelName: 'Missed Call Notifications',
        channelDescription: 'Notification channel for missed calls',
        importance: NotificationImportance.High,
        defaultColor: Color(0xFFFF0000),
        ledColor: Colors.white,
      ),
    ],
  );

  log("📨 BACKGROUND MESSAGE");
  log("📨 Data: ${message.data}");

  final callData = FCMService.instance.extractCallData(message);

  if (callData != null && callData['redirection_type'] == 'incoming_call') {
    await FCMService.instance.showIncomingCallNotification(callData);
  } else if (callData != null && callData['redirection_type'] == 'call_ended') {
    log('📴 BACKGROUND: Call ended notification received $callData');
    
    // Dismiss all incoming call notifications
    await AwesomeNotifications().dismissAllNotifications();
    
    // Extract caller info from FCM data
    String callerName = message.data["caller_name"] ?? 'Unknown';
    String conversationId = message.data["call_id"] ?? '';
    String callType = message.data["call_type"] ?? 'audio';
    
    log('🔍 BACKGROUND: Creating missed call notification');
    log('🔍 conversationId: $conversationId');
    log('🔍 callerName: $callerName');
    log('🔍 callType: $callType');

    // Create missed call notification
    // NOTE: Backend sends data-only FCM (no notification field), so we must create
    // a visible notification here. We use AwesomeNotifications which will trigger
    // the notification service handler when tapped.
    try {
      final notificationTitle = callType == 'video' 
          ? "Missed Video Call 📹"
          : "Missed Call 📲";
      final notificationBody = callType == 'video'
          ? 'You missed a video call from $callerName'
          : 'You missed a call from $callerName';
      
      await AwesomeNotifications().createNotification(
        content: NotificationContent(
          id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
          channelKey: 'missed_call_channel',
          title: notificationTitle,
          body: notificationBody,
          notificationLayout: NotificationLayout.Default,
          category: NotificationCategory.MissedCall,
          actionType: ActionType.Default, // ✅ Makes notification tappable
          payload: {
            'redirection_type': 'chat',
            'conversationId': conversationId,
          },
          wakeUpScreen: true,
        ),
      );
      log('✅ BACKGROUND: Missed call notification created and will trigger NotificationService when tapped');
    } catch (e) {
      log('❌ BACKGROUND: Failed to create notification: $e');
    }
  } else if (callData != null && callData['redirection_type'] == 'call_reject') {
    log('❌ BACKGROUND: Call rejection received');
    log('❌ Call data: $callData');
    
    // Dismiss all incoming call notifications
    await AwesomeNotifications().dismissAllNotifications();
    
    // Try to end the call if CallController exists
    try {
      final callController = Get.find<CallController>();
      final callId = message.data['call_id'];
      
      log('❌ Processing call rejection for call_id: $callId');
      log('❌ Current call_id: ${callController.currentCallId}');
      
      if (callId == callController.currentCallId) {
        log('❌ Call IDs match - ending call');
        callController.handleCallRejected({'call_id': callId});
      } else {
        log('⚠️ Call ID mismatch - ignoring rejection');
      }
    } catch (e) {
      log('❌ No active call controller in background: $e');
    }
  }
}
