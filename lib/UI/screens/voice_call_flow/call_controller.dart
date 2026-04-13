import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ringtone_player/flutter_ringtone_player.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/apis/api_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:neho_app/infrastructure/models/call_models.dart';
import 'package:neho_app/infrastructure/services/agora_rtm_service.dart';
import 'package:neho_app/UI/screens/voice_call_flow/api_services.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';
import 'package:neho_app/infrastructure/services/permission_service.dart';
import 'package:neho_app/UI/common_widgets/permission_dialog.dart';

class CallController extends GetxController with WidgetsBindingObserver {
  // Services
  late AgoraRTMService rtmService;
  late ApiService apiService;
  RtcEngine? rtcEngine;

  // Constructor
  CallController() {
    log("🏗️ CallController Constructor Called!");
  }
  
  // Call State
  final Rx<CallStatus> callStatus = CallStatus.idle.obs;
  final RxBool isCallActive = false.obs;
  
  // Call Data
  String? currentCallId;
  String? currentChannelName;
  String? currentRtcToken;
  String? remoteUserId;
  RxString remoteName = ''.obs;
  RxString remoteImage = ''.obs;
  CallType? currentCallType;
  List<String>? remoteFcmTokens; // Store remote user's FCM tokens for fallback
  String? myName; // Store current user's name for FCM notifications
  String? myUserId; // Store current user's ID for navigation
  
  // Agora State
  final RxInt remoteUid = 0.obs;
  final RxInt localUid = 0.obs;
  final RxBool isAudioMuted = false.obs;
  final RxBool isVideoMuted = false.obs;
  final RxBool isSpeakerOn = false.obs;
  final RxBool isFrontCamera = true.obs;
  
  // Timers
  Timer? callTimer;
  Timer? timeoutTimer; // Use for both ringing (30s) and connecting (60s) timeouts
  final RxInt callDuration = 0.obs;
  
  // ✅ Time-based guards to prevent premature disconnection
  DateTime? callAcceptedTime;
  DateTime? callStartTime;
  
  // Permission handling
  bool waitingForPermission = false;

  // Constants
  static const int ringingTimeoutSeconds = 30;
  static const int connectionTimeoutSeconds = 60;
  
  @override
  void onInit() {
    super.onInit();
    rtmService = Get.put(AgoraRTMService());
    apiService = Get.find<ApiService>();
    rtmService.init();
    
    // Listen to RTM connection to re-login if needed
    ever(rtmService.isConnected, (connected) {
      if (connected) {
        log("✅ CallController: RTM Connected");
      } else {
        log("⚠️ CallController: RTM Disconnected");
      }
    });

    // Register lifecycle observer for permission handling
    WidgetsBinding.instance.addObserver(this);
    log("✅ Lifecycle observer registered");
    
    // Auto-login removed: We rely on FCM for incoming calls 
    // and 'generate-token' API for outgoing calls.
    // This prevents "Invalid Token" error at startup since we don't have a global RTM token.
  }


  
  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    endCall(reason: 'controller_closed');
    rtcEngine?.release();
    super.onClose();
  }
  
  // Lifecycle callback - detects app resume from settings
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    debugPrint("🔄 App lifecycle changed: $state");
    if (state == AppLifecycleState.resumed && waitingForPermission) {
      debugPrint("⬇️ App resumed from settings - rechecking permissions...");
      recheckPermissionsAndContinue();
    }
  }

  // ===========================================================================
  // Message Handling
  // ===========================================================================

  Future<void> receiveIncomingCall({
    required String callId,
    required String callerId,
    required String callerName,
    required String callerImage,
    required CallType callType,
    required String channelName,
    required String token,
  }) async {
    // Construct data map matching RTM invite format
    final data = {
      'type': RTMMessageType.callInvite,
      'call_id': callId,
      'caller_id': callerId,
      'caller_name': callerName,
      'caller_image': callerImage,
      'call_type': callType == CallType.video ? 'video' : 'audio',
      'channel_name': channelName,
      'rtc_token': token,
    };
    
    // Delegate to existing handler
    handleRTMMessage(data, callerId);
  }

  void handleRTMMessage(Map<String, dynamic> data, String peerId, {bool fromColdStart = false}) {
    if (data['type'] == null) return;
    
    final type = data['type'];
    log("📞 Handling RTM Message: $type from $peerId (fromColdStart: $fromColdStart)");
    
    switch (type) {
      case RTMMessageType.callInvite:
        handleIncomingCall(data, peerId, fromColdStart: fromColdStart);
        break;
      case RTMMessageType.callAccept:
        handleCallAccepted(data);
        break;
      case RTMMessageType.callReject:
        handleCallRejected(data);
        break;
      case RTMMessageType.callCancel:
        handleCallCancelled(data);
        break;
      case RTMMessageType.callEnd:
        handleCallEnded(data);
        break;
      case RTMMessageType.callBusy:
        handleCallBusy(data);
        break;
    }
  }

  // ===========================================================================
  // Helper methods for UI
  Future<void> startAudioCall({
    required String userId,
    required String userName,
    required String userImage,
    required String conversationId,
    required BuildContext context,
  }) async {
    await startCall(
      userId: userId,
      userName: userName,
      userImage: userImage,
      conversationId: conversationId,
      callType: CallType.audio,
      context: context
    );
  }

  Future<void> startVideoCall({
    required String userId,
    required String userName,
    required String userImage,
    required String conversationId,
    required BuildContext context,

  }) async {
    await startCall(
      userId: userId,
      userName: userName,
      userImage: userImage,
      conversationId: conversationId,
      callType: CallType.video,
      context: context
    );
  }

  // ===========================================================================
  // Outgoing Call Flow
  // ===========================================================================

  Future<void> startCall({
    required String userId,
    required String userName,
    required String userImage,
    required String conversationId,
    required CallType callType,
    required BuildContext context,
  }) async {
    if (userId.isEmpty) {
       Get.snackbar('Error', 'Invalid user ID');
       return;
    }
    
    // 0. Check if already in call
    if (callStatus.value != CallStatus.idle) {
      Get.snackbar('Error', 'You are already in a call');
      return;
    }

    try {
      // 1. Check permissions
      debugPrint("🔵 OUTGOING CALL - Checking permissions...");
      final hasPermission = await checkAndRequestPermissions(callType,context);
      debugPrint("🔵 Permission result: $hasPermission");
      if (!hasPermission) {
        debugPrint("🔵 Permission denied - cannot start call");
        return;
      }
      
      callStatus.value = CallStatus.initiating;
      
      // 2. Generate tokens from backend FIRST (to get RTM token)
      final tokenData = await apiService.generateAgoraToken(
        conversationId: conversationId,
        matchedUserId: userId,
        callType: callType.name,
      ); 
      
      currentCallId = conversationId;
      currentChannelName = tokenData['channel_name'] ?? conversationId;
      currentRtcToken = tokenData['token'] ?? tokenData['rtc_token'];
      final rtmToken = tokenData['rtm_token']; // Extract RTM token
      
      if (currentRtcToken == null || currentRtcToken!.isEmpty) {
        throw Exception('Failed to generate RTC token');
      }
      
      // 3. Ensure RTM is connected (with token if available)
      if (!rtmService.isConnected.value) {
        log('⚠️ RTM not connected, attempting to connect...');
        try {
          final currentUserId = (await SharedPreferenceService.getUserId).toString();
          if (currentUserId.isEmpty || currentUserId == "null") {
            log('⚠️ Cannot connect RTM: User ID is null/empty');
          } else {
            // Login with RTM token if available
            if (rtmToken != null && rtmToken.isNotEmpty) {
              log('🔑 Logging into RTM with token...');
              await rtmService.login(currentUserId, token: rtmToken);
            } else {
              log('⚠️ No RTM token provided, attempting login without token...');
              await rtmService.login(currentUserId);
            }
            
            // Wait a bit for connection to establish
            await Future.delayed(const Duration(milliseconds: 500));
            
            if (!rtmService.isConnected.value) {
              log('⚠️ RTM connection failed - will use FCM for signaling');
            } else {
              log('✅ RTM connected successfully');
            }
          }
        } catch (e) {
          log('⚠️ RTM connection error (non-blocking): $e');
          log('ℹ️ Call will proceed using FCM for signaling');
          // Don't block the call - FCM notifications will handle signaling
        }
      } else {
        log('✅ RTM already connected');
      }

      // 4. Store call data
      remoteUserId = userId;
      remoteName.value = userName;
      remoteImage.value = userImage;
      currentCallType = callType;
      isCallActive.value = true;
      
      // Store FCM tokens for fallback notifications
      final remoteFcmTokensList = tokenData['fcm_tokens'];
      if (remoteFcmTokensList != null && remoteFcmTokensList is List && remoteFcmTokensList.isNotEmpty) {
        remoteFcmTokens = List<String>.from(remoteFcmTokensList);
        log('📱 Stored ${remoteFcmTokens!.length} FCM tokens for fallback');
        for (int i = 0; i < remoteFcmTokens!.length; i++) {
          final token = remoteFcmTokens![i];
          log('   Token $i: ${token.substring(0, 20)}...${token.substring(token.length - 10)}');
        }
      } else {
        log('⚠️ No FCM tokens received from backend!');
      }
      
      // Get User Details
      final currentId = (await SharedPreferenceService.getUserId).toString();
      final userDetailsStr = await SharedPreferenceService.getUserDetail;
      
      String callerName = "Unknown User";
      String callerImage = "";
      String callerId = currentId;
      
      if (userDetailsStr != null && userDetailsStr.isNotEmpty) {
        try {
          final userMap = jsonDecode(userDetailsStr);
          // Adjust keys based on actual user model structure
          callerName = userMap['name'] ?? userMap['user_name'] ?? "Unknown User";
          // Check for profile image or similar key
          callerImage = userMap['profile_image'] ?? userMap['user_image'] ?? "";
          if (callerImage.isNotEmpty && !callerImage.startsWith('http')) {
             // Handle relative paths if needed, or leave empty if invalid
             // Assuming full URL for now
          }
        } catch (e) {
          log("❌ Error parsing user details: $e");
        }
      }
      
      // Store caller's own name and ID for FCM notifications
      myName = callerName;
      myUserId = callerId;
      
      // 5. Send Invite
      final invite = CallInviteMessage(
        callId: currentCallId!,
        callerId: currentId,
        callerName: callerName,       
        callerImage: callerImage,             
        callType: callType == CallType.video ? 'video' : 'audio',
        channelName: currentChannelName!,
        rtcToken: currentRtcToken!,
      );
      
      // Send invite via RTM
      // Send invite via RTM (Soft Fail: Proceed even if RTM fails, rely on FCM)
      try {
        await rtmService.sendMessage(userId, invite.toJson());
      } catch (e) {
        log("⚠️ RTM Send Invite Failed (Proceeding with FCM): $e");
      }

      // 6. Send FCM Notification (Critical for Offline/Killed Support)
      final fcmTokensList = tokenData['fcm_tokens'];
      if (fcmTokensList != null && fcmTokensList is List && fcmTokensList.isNotEmpty) {
         sendIncomingCallNotification(
           fcmTokens: List<String>.from(fcmTokensList),
           callerName: callerName,
           inviteData: invite.toJson(),
         );
      }

      // Send to FCM as backup (if available from backend)
      // Note: Backend should handle FCM logic if user is offline, 
      // but we can also trigger it here if API supports it.

      
      // 6. Navigate to screen
      if (callType == CallType.audio) {
        Get.toNamed(RoutesConstants.audioOutgoingCallScreen);
      } else {
        Get.toNamed(RoutesConstants.videoOutgoingCallScreen);
      }
      
      // 7. Start Ringing state
      callStatus.value = CallStatus.ringing;
      startCallTimeout(seconds: ringingTimeoutSeconds, onTimeout: () {
        endCall(reason: 'no_answer');
        Get.snackbar('No Answer', 'User did not answer');
      });

      // 8. Join RTC channel (caller joins immediately to be ready)
      await joinRTCChannel();
      
    } catch (e) {
      log('❌ Start Call Error: $e');
      callStatus.value = CallStatus.failed;
      Get.snackbar('Error', 'Could not start call: $e');
      cleanup();
    }
  }

  void handleCallAccepted(Map<String, dynamic> data) {
    if (data['call_id'] != currentCallId) return;
    
    log("✅ Call Accepted by Receiver");
    callStatus.value = CallStatus.connecting;
    cancelTimeout();
    
    // We are already joining/joined the channel in startCall
    // Just wait for remote user join event
  }

  void handleCallRejected(Map<String, dynamic> data) {
    if (data['call_id'] != currentCallId) return;
    log("❌ Call Rejected by Receiver");
    Get.snackbar('Call Rejected', 'User declined the call');
    endCall(reason: 'rejected');
  }

  void handleCallBusy(Map<String, dynamic> data) {
    if (data['call_id'] != currentCallId) return;
    log("⚠️ User is Busy");
    Get.snackbar('User Busy', 'User is currently in another call');
    endCall(reason: 'busy');
  }

  // ===========================================================================
  // Incoming Call Flow
  // ===========================================================================

  void handleIncomingCall(Map<String, dynamic> data, String peerId, {bool fromColdStart = false}) {
    final invite = CallInviteMessage.fromJson(data);
    
    log("📞 _handleIncomingCall called (fromColdStart: $fromColdStart)");
    
    // 1. Check if already busy
    if (callStatus.value != CallStatus.idle) {
      log("⚠️ Already in a call, sending busy signal");
      rtmService.sendMessage(peerId, {
        'type': RTMMessageType.callBusy,
        'call_id': invite.callId
      });
      return;
    }
    
    // 2. Setup incoming call data
    log("📞 Setting up call data:");
    log("   - callId: ${invite.callId}");
    log("   - channelName: ${invite.channelName}");
    log("   - callerId: ${invite.callerId}");
    log("   - callerName: ${invite.callerName}");
    log("   - callType: ${invite.callType}");
    log("   - token length: ${invite.rtcToken.length}");
    
    currentCallId = invite.callId;
    currentChannelName = invite.channelName;
    currentRtcToken = invite.rtcToken;
    remoteUserId = invite.callerId;
    remoteName.value = invite.callerName;
    remoteImage.value = invite.callerImage;
    currentCallType = invite.callType == 'video' ? CallType.video : CallType.audio;
    isCallActive.value = true;
    
    // 3. Show Incoming Screen (SKIP if from cold start)
    callStatus.value = CallStatus.ringing;
    
    if (fromColdStart) {
      log("🚫 Skipping navigation to incoming screen (fromColdStart=true)");
      log("   acceptIncomingCall() will navigate directly to active call screen");
    } else {
      log("📱 Navigating to incoming call screen...");
      // Determine screen based on type
      if (currentCallType == CallType.audio) {
        log("🔄 Routing to Audio Incoming Screen (Named)...");
        Get.toNamed(RoutesConstants.audioIncomingCallScreen);
      } else {
        log("🔄 Routing to Video Incoming Screen (Named)...");
        Get.toNamed(RoutesConstants.videoIncomingCallScreen);
      }
    }
    
    // 4. Play Ringtone (only if not from cold start, as user already accepted)
    if (!fromColdStart) {
      log("🎵 Starting ringtone...");
      _startRinging();
    } else {
      log("🚫 Skipping ringtone (fromColdStart=true)");
    }
    
    // 5. Start Timeout (Wait for user to accept) - only if not from cold start
    if (!fromColdStart) {
      log("⏱️ Starting ringing timeout (${ringingTimeoutSeconds}s)...");
      startCallTimeout(seconds: ringingTimeoutSeconds, onTimeout: () {
         // Missed call
         log("⏱️ Ringing timeout - missed call");
         stopRinging();
         cleanup();
         if (Get.isDialogOpen ?? false) Get.back(); // Or close screen
         // Could send "timeout" message to caller if needed, but caller controls main timeout
      });
    } else {
      log("🚫 Skipping timeout (fromColdStart=true)");
    }
    
    log("✅ _handleIncomingCall completed");
  }

  // Ensure RTM is connected (Login if needed)
  Future<void> verifyRtmConnection() async {
    if (rtmService.isConnected.value) {
      log("✅ RTM already connected");
      return;
    }

    log("⏳ RTM Disconnected. Attempting to auto-login...");
    try {
      final userId = (await SharedPreferenceService.getUserId).toString();
      if (userId.isEmpty || userId == "null") {
        log("❌ Cannot auto-login RTM: User ID is null/empty");
        return;
      }
      
      // First attempt
      await rtmService.login(userId);
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Retry if failed
      if (!rtmService.isConnected.value) {
        log("⚠️ RTM not connected after first attempt, retrying...");
        await Future.delayed(const Duration(milliseconds: 500));
        await rtmService.login(userId);
        await Future.delayed(const Duration(milliseconds: 500));
        
        if (!rtmService.isConnected.value) {
          log("❌ RTM still not connected after retry");
        } else {
          log("✅ RTM connected on retry");
        }
      } else {
        log("✅ RTM connected successfully");
      }
    } catch (e) {
      log("❌ Failed to auto-login RTM: $e");
    }
  }

  // ===========================================================================
  // Permission Handling
  // ===========================================================================
  
  /// Check and request permissions for call type
  /// Shows native permission dialog first, then settings dialog only if permanently denied
  Future<bool> checkAndRequestPermissions(CallType callType,BuildContext context) async {
    debugPrint("🔒🔒🔒 PERMISSION CHECK STARTED");
    debugPrint("   Call type: ${callType == CallType.audio ? 'AUDIO' : 'VIDEO'}");
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    if (callType == CallType.audio) {
      // Audio call - mic only
      debugPrint("   Checking microphone permission...");
      final hasMic = await PermissionService.hasMicrophonePermission();
      debugPrint("   hasMic: $hasMic");
      
      if (hasMic) {
        debugPrint("   ✅ Microphone already granted - RETURNING TRUE");
        return true;
      }
      
      // NOT granted - request via native system dialog
      debugPrint("   ⚠️ Requesting system microphone permission...");
      final status = await PermissionService.requestMicrophone();
      debugPrint("   Result: isGranted=${status.isGranted}, isDenied=${status.isDenied}, isPermanentlyDenied=${status.isPermanentlyDenied}");
      
      if (status.isGranted) {
        debugPrint("   ✅ GRANTED - RETURNING TRUE");
        return true;
      } else if (status.isPermanentlyDenied) {
        debugPrint("   ⚠️ PERMANENTLY DENIED - Showing settings dialog");
        await showSettingsDialog(requestCamera: false);
        return false; // Will resume via lifecycle callback if user grants permission
      } else {
        debugPrint("   ❌ TEMPORARILY DENIED - Showing snackbar");
        Get.snackbar('Permission Required', 'Microphone permission is required to make calls');
        return false;
      }
    } else {
      // Video call - mic + camera
      debugPrint("   Checking video permissions...");
      final hasMic = await PermissionService.hasMicrophonePermission();
      final hasCam = await PermissionService.hasCameraPermission();
      debugPrint("   hasMic: $hasMic, hasCam: $hasCam");
      
      if (hasMic && hasCam) {
        debugPrint("   ✅ All permissions already granted - RETURNING TRUE");
        return true;
      }
      
      // NOT all granted - request via native system dialogs
      debugPrint("   ⚠️ Requesting system permissions...");
      final statuses = await PermissionService.requestCameraAndMicrophone();
      debugPrint("   Results: $statuses");
      
      final allGranted = statuses.values.every((s) => s.isGranted);
      final anyPermanentlyDenied = statuses.values.any((s) => s.isPermanentlyDenied);
      debugPrint("   allGranted: $allGranted, anyPermanentlyDenied: $anyPermanentlyDenied");
      
      if (allGranted) {
        debugPrint("   ✅ ALL GRANTED - RETURNING TRUE");
        return true;
      } else if (anyPermanentlyDenied) {
        debugPrint("   ⚠️ SOME PERMANENTLY DENIED - Showing settings dialog");
        await showSettingsDialog(requestCamera: true);
        return false; // Will resume via lifecycle callback if user grants permissions
      } else {
        debugPrint("   ❌ SOME TEMPORARILY DENIED - Showing snackbar");
        Get.snackbar(AppConstants.permissionRequired.tr, AppConstants.cameraMicrophoneText.tr);
        if(context.mounted) {
          MethodConstants.showCustomToastNotification(
            message: AppConstants.cameraMicrophoneText.tr,
            status: 0,
            title: AppConstants.permissionRequired.tr,
            toastColor: customColors.successColor!,
            context: context,
          );
        }
        return false;
      }
    }
  }
  
  /// Show settings dialog when permission is denied
  Future<void> showSettingsDialog({required bool requestCamera}) async {
    waitingForPermission = true;
    
    await Get.dialog(
      PermissionDialog(
        title: AppConstants.permissionDenied.tr,
        message: 'Please enable ${requestCamera ? "camera and microphone" : "microphone"} in app settings to make calls',
        icon: Icons.settings,
        iconColor: const Color(0xFFFF006B),
        showSettings: true,
        onSettings: () async {
          debugPrint("⚙️ Opening app settings...");
          Get.back();
          await PermissionService.open();
          // _waitingForPermission stays true - will check on resume
        },
        onCancel: () {
          debugPrint("\u274c User cancelled settings navigation");
          waitingForPermission = false;
          Get.back();
          endCall(reason: 'permissions_denied');
        },
      ),
      barrierDismissible: false,
    );
  }
  
  /// Re-check permissions when app resumes from settings
  Future<void> recheckPermissionsAndContinue() async {
    debugPrint("🔄 Rechecking permissions after settings return...");
    waitingForPermission = false;
    
    if (currentCallType == null) {
      debugPrint("⚠️ No active call - ignoring permission recheck");
      return;
    }
    
    // Just check if permissions are now granted (don't request again)
    final hasMic = await PermissionService.hasMicrophonePermission();
    final hasCam = currentCallType == CallType.video 
        ? await PermissionService.hasCameraPermission() 
        : true;
    
    if (hasMic && hasCam) {
      debugPrint("✅ Permissions granted after settings - continuing with call...");
      // Continue with call acceptance, skipping permission check
      await acceptCallWithoutPermissionCheck();
    } else {
      debugPrint("❌ Permissions still denied after settings - ending call");
      endCall(reason: 'permissions_denied');
    }
  }
  
  /// Accept call without permission check (used after settings return)
  Future<void> acceptCallWithoutPermissionCheck() async {
    debugPrint("📞 Accepting call (permissions already verified)...");
    
    stopRinging();
    cancelTimeout();
    
    try {
      // 1. Verify RTM
      debugPrint("📞 Step 1: Verifying RTM connection...");
      await verifyRtmConnection();
      debugPrint("✅ RTM verification completed");
      
      // 2. Set connecting status
      debugPrint("📞 Step 2: Setting status to connecting...");
      callStatus.value = CallStatus.connecting;
      
      // 3. Join RTC Channel
      debugPrint("📞 Step 3: Joining RTC channel...");
      await joinRTCChannel();
      debugPrint("✅ RTC channel joined successfully");
      
      // Set timestamps for guards
      callAcceptedTime = DateTime.now();
      callStartTime = DateTime.now();
      debugPrint("⏰ Call timestamps set - guards active");
      
      // 4. Send Accept Message
      log("📤 Step 4: Sending accept message to RTM...");
      if (rtmService.isConnected.value && remoteUserId != null) {
        try {
          await rtmService.sendMessage(remoteUserId!, {
            'type': RTMMessageType.callAccept,
            'call_id': currentCallId
          });
          log("✅ Accept message sent to caller");
        } catch (e) {
          log("⚠️ Failed to send accept message: $e (RTC still works)");
        }
      } else {
        log("⚠️ RTM not connected, accept message not sent (RTC still works)");
      }
      
      // 5. Navigate to Call Screen
      debugPrint("📱 Step 5: Navigating to active call screen...");
      if (currentCallType == CallType.audio) {
        Get.offNamed(RoutesConstants.audioOutgoingCallScreen);
      } else {
        Get.offNamed(RoutesConstants.videoOutgoingCallScreen);
      }
      
      debugPrint("✅ Call accepted successfully");
    } catch (e) {
      debugPrint('❌ Accept Call Error: $e');
      log('❌ Accept Call Error: $e');
      endCall(reason: 'error_accepting');
    }
  }

  // ===========================================================================
  // Call Acceptance
  // ===========================================================================

  Future<void> acceptIncomingCall(context) async {
    debugPrint("📞📞📞 acceptIncomingCall() STARTED");
    debugPrint("🟢🟢🟢 ENTRY POINT - acceptIncomingCall");
    debugPrint("   - currentCallId: $currentCallId");
    debugPrint("   - currentCallType: $currentCallType");
    debugPrint("   - remoteUserId: $remoteUserId");
    log("📞 acceptIncomingCall() STARTED");
    log("   - currentCallId: $currentCallId");
    log("   - currentCallType: $currentCallType");
    log("   - remoteUserId: $remoteUserId");
    
    stopRinging();
    cancelTimeout(); // Cancel ringing timeout
    debugPrint("🟢 Ringing stopped, timeout cancelled");
    
    try {
      // 0. ✅ CHECK PERMISSIONS FIRST
      debugPrint("� About to call _checkAndRequestPermissions...");
      debugPrint("�📞 Step 0: Checking permissions...");
      final hasPermissions = await checkAndRequestPermissions(currentCallType!,context);
      debugPrint("🟢 _checkAndRequestPermissions returned: $hasPermissions");
      if (!hasPermissions) {
        debugPrint("❌ Permissions not granted - call cannot proceed");
        log("❌ Call acceptance blocked - permissions denied");
        // Don't end call yet - user might grant in settings
        // endCall will be called from _recheckPermissionsAndContinue if still denied
        return;
      }
      debugPrint("✅ Step 0 complete: Permissions verified");
      
      // 1. ✅ CRITICAL: Verify RTM FIRST (blocking) to ensure signaling is ready
      debugPrint("📞 Step 1: Verifying RTM connection...");
      log("📞 Step 1: Verifying RTM connection...");
      await verifyRtmConnection();
      debugPrint("✅ RTM verification completed");
      
      // 2. Set connecting status
      debugPrint("📞 Step 2: Setting status to connecting...");
      log("📞 Step 2: Setting status to connecting...");
      callStatus.value = CallStatus.connecting;
      
      // 3. Join RTC Channel
      debugPrint("📞 Step 3: Joining RTC channel...");
      log("📞 Step 3: Joining RTC channel...");
      await joinRTCChannel();
      debugPrint("✅ RTC channel joined successfully");
      log("✅ RTC channel joined successfully");
      
      // ✅ Set timestamps for time-based guards
      callAcceptedTime = DateTime.now();
      callStartTime = DateTime.now();
      debugPrint("⏰ Call timestamps set - guards active");
      
      // 4. Send Accept Message (RTM is already connected from step 1)
      log("📤 Step 4: Sending accept message to RTM...");
      if (rtmService.isConnected.value && remoteUserId != null) {
        try {
          await rtmService.sendMessage(remoteUserId!, {
            'type': RTMMessageType.callAccept,
            'call_id': currentCallId
          });
          log("✅ Accept message sent to caller");
        } catch (e) {
          log("⚠️ Failed to send accept message: $e (RTC still works)");
        }
      } else {
        log("⚠️ RTM not connected, accept message not sent (RTC still works)");
      }
      
      // 5. Navigate to Call Screen
      debugPrint("📱📱📱 Step 5: Navigating to active call screen...");
      log("📱 Step 5: Navigating to active call screen...");
      if (currentCallType == CallType.audio) {
        debugPrint("   → Navigating to: ${RoutesConstants.audioOutgoingCallScreen}");
        log("   - Navigating to: ${RoutesConstants.audioOutgoingCallScreen}");
        Get.offNamed(RoutesConstants.audioOutgoingCallScreen);
        debugPrint("   ✅ Audio call screen navigation completed");
      } else {
        debugPrint("   → Navigating to: ${RoutesConstants.videoOutgoingCallScreen}");
        log("   - Navigating to: ${RoutesConstants.videoOutgoingCallScreen}");
        Get.offNamed(RoutesConstants.videoOutgoingCallScreen);
        debugPrint("   ✅ Video call screen navigation completed");
      }
      log("✅ Navigation completed");
      
      debugPrint("✅✅✅ acceptIncomingCall() COMPLETED SUCCESSFULLY");
      log("✅ acceptIncomingCall() COMPLETED SUCCESSFULLY");
    } catch (e, stackTrace) {
      debugPrint('❌❌❌ Accept Call Error: $e');
      debugPrint('❌ Error Type: ${e.runtimeType}');
      debugPrint('❌ Current Status: ${callStatus.value}');
      log('❌❌❌ Accept Call Error: $e');
      log('❌ Error Type: ${e.runtimeType}');
      log('❌ Stack trace: $stackTrace');
      log('❌ Current Status: ${callStatus.value}');
      log('❌ RTM Connected: ${rtmService.isConnected.value}');
      endCall(reason: 'error_accepting');
    }
  }



  Future<void> rejectIncomingCall() async {
    stopRinging();
    cancelTimeout();
    
    try {
      await verifyRtmConnection();

      log("📤 Sending callReject to $remoteUserId...");
      
      // Try sending via RTM
      bool rtmSent = false;
      try {
        await rtmService.sendMessage(remoteUserId!, {
          'type': RTMMessageType.callReject,
          'call_id': currentCallId
        });
        log("✅ Reject message sent via RTM");
        rtmSent = true;
      } catch (e) {
        log("⚠️ RTM send failed: $e");
      }
      
      // Fallback to FCM if RTM failed or not connected
      if (!rtmSent || !rtmService.isConnected.value) {
        if (remoteFcmTokens != null && remoteFcmTokens!.isNotEmpty) {
          log("📱 Using FCM fallback to send rejection notification");
          await sendCallEndNotification(
            fcmTokens: remoteFcmTokens!,
            messageType: RTMMessageType.callReject,
            callId: currentCallId ?? '',
            callerName: myName ?? 'Unknown',
            callerId: myUserId ?? remoteUserId ?? '',
            callType: currentCallType == CallType.video ? 'video' : 'audio',
          );
          log("✅ Rejection sent via FCM");
        } else {
          log("⚠️ No FCM tokens available for fallback");
        }
      }
    } catch (e) {
      log('❌ Reject Message Error: $e');
    }
    
    cleanup();
    Get.back(); // Close incoming screen
  }

  // ===========================================================================
  // Common Logic (End, Cancel, RTC)
  // ===========================================================================

  // ✅ Refactored to simply delegation to endCall
  void handleCallCancelled(Map<String, dynamic> data) {
    if (data['call_id'] != currentCallId) {
      log("⚠️ Received cancel for different call: ${data['call_id']} vs $currentCallId");
      return;
    }
    
    // ✅ TIME-BASED GUARD: Only ignore cancellation if we just accepted (within 3 seconds)
    if (callAcceptedTime != null) {
      final elapsed = DateTime.now().difference(callAcceptedTime!);
      if (elapsed.inSeconds < 3) {
        log("⚠️ Received cancel right after accepting - ignoring race condition (${elapsed.inSeconds}s)");
        return;
      }
    }
    
    log("❌❌❌ CALL CANCELLED BY CALLER ❌❌❌");
    cancelTimeout();
    
    // Delegate to endCall with fromRemote=true (so we don't send message back)
    endCall(reason: 'caller_cancelled', fromRemote: true);
    
    if (callStatus.value == CallStatus.ringing) {
      Get.snackbar('Call Cancelled', 'The caller has ended the call');
    }
  }

  void handleCallEnded(Map<String, dynamic> data) {
    if (data['call_id'] != currentCallId) {
      log("⚠️ Received end for different call: ${data['call_id']} vs $currentCallId");
      return;
    }
    
    // ✅ FILTER STALE MESSAGES: Ignore if we just accepted and are connecting
    if (callStatus.value == CallStatus.connecting) {
      log("⚠️ Received end while connecting - ignoring stale message");
      log("   - This is likely a queued message from before app launched");
      return;
    }
    
    // ✅ TIME-BASED FILTER: Ignore messages within 3 seconds of call start
    if (callStartTime != null) {
      final elapsed = DateTime.now().difference(callStartTime!);
      if (elapsed.inSeconds < 3) {
        debugPrint("🚫 Ignoring end message - call just started ${elapsed.inSeconds}s ago");
        log("🚫 Ignoring stale end message (${elapsed.inSeconds}s)");
        return;
      }
    }
    
    log("❌❌❌ CALL ENDED BY PEER ❌❌❌");
    log("   - Reason: Remote user ended the call");
    log("   - Current status: ${callStatus.value}");
    log("   - Call ID: $currentCallId");
    endCall(reason: 'peer_ended', fromRemote: true);
  }

  Future<void> endCall({String? reason, bool fromRemote = false}) async {
    log("❌ endCall() CALLED");
    log("   - Reason: ${reason ?? 'unknown'}");
    log("   - Current status: ${callStatus.value}");
    log("   - Current route: ${Get.currentRoute}");
    
    // ✅ Guard: Don't process if already idle
    if (callStatus.value == CallStatus.idle) {
      log("⚠️ endCall() called but already idle - ignoring");
      return;
    }
    
    // ✅ Allow explicit actions to bypass guards
    bool isExplicitAction = reason == 'peer_ended' || 
                            reason == 'caller_cancelled' || 
                            reason == 'user_ended' || 
                            reason == 'user_back_button' ||
                            reason == 'permissions_denied' ||
                            reason == 'error_accepting' ||
                            reason == 'no_answer' ||
                            reason == 'rejected' ||
                            reason == 'busy';

    // ✅ CONDITIONAL GUARD: Block automatic/system ends within settling period (3s)
    // But ALWAYS allow explicit user actions or definitive peer events
    if (callAcceptedTime != null && !isExplicitAction) {
      final elapsed = DateTime.now().difference(callAcceptedTime!);
      if (elapsed.inSeconds < 3) {
        debugPrint("🚫 BLOCKED automatic endCall - call just started ${elapsed.inSeconds}s ago (reason: $reason)");
        log("🚫 BLOCKED endCall - settling period (${elapsed.inSeconds}s, reason: $reason)");
        return;
      }
    }
    
    debugPrint("⚠️ endCall proceeding: reason=$reason, elapsed=${callAcceptedTime != null ? DateTime.now().difference(callAcceptedTime!).inSeconds : 'N/A'}s");
    
    // Capture status before changing it (for message type logic)
    CallStatus previousStatus = callStatus.value;
    
    // 1. Send End message FIRST (while RTM is still connected)
    log("🔍 DEBUG: Checking if should send RTM message...");
    log("🔍 DEBUG: fromRemote=$fromRemote, remoteUserId=$remoteUserId, previousStatus=$previousStatus");
    
    if (!fromRemote && remoteUserId != null && previousStatus != CallStatus.idle && previousStatus != CallStatus.ended) {
       log("✅ DEBUG: Conditions met, sending RTM message...");
       try {
        final messageType = (previousStatus == CallStatus.ringing || previousStatus == CallStatus.initiating) 
            ? RTMMessageType.callCancel 
            : RTMMessageType.callEnd;
            
        log("📤 Sending $messageType message to $remoteUserId");
        log("📤 Message type value: $messageType");
        
        // Check RTM connection status
        log("🔍 RTM Connection Status: ${rtmService.isConnected.value}");
        if (!rtmService.isConnected.value) {
          log("❌ RTM is NOT connected! Attempting to reconnect...");
          try {
            final currentUserId = (await SharedPreferenceService.getUserId).toString();
            if (currentUserId.isNotEmpty && currentUserId != "null") {
              await rtmService.login(currentUserId);
              await Future.delayed(const Duration(milliseconds: 300));
              log("🔍 RTM reconnection attempt result: ${rtmService.isConnected.value}");
            }
          } catch (e) {
            log("❌ RTM reconnection failed: $e");
          }
        }
        
        // Try sending via RTM
        bool rtmSent = false;
        try {
          await rtmService.sendMessage(remoteUserId!, {
             'type': messageType,
             'call_id': currentCallId
          });
          log("✅ RTM message sent successfully");
          rtmSent = true;
        } catch (e) {
          log("⚠️ RTM send failed: $e");
        }
        
        // Fallback to FCM if RTM failed or not connected
        if (!rtmSent || !rtmService.isConnected.value) {
          if (remoteFcmTokens != null && remoteFcmTokens!.isNotEmpty) {
            log("📱 Using FCM fallback to send $messageType notification");
            await sendCallEndNotification(
              fcmTokens: remoteFcmTokens!,
              messageType: messageType,
              callId: currentCallId ?? '',
              callerName: myName ?? 'Unknown', // Pass caller's own name
              callerId: myUserId ?? remoteUserId ?? '', // Pass caller's ID for navigation
              callType: currentCallType == CallType.video ? 'video' : 'audio', // ✅ Pass call type
            );
          } else {
            log("⚠️ No FCM tokens available for fallback");
          }
        }
       } catch (e) {
         log("⚠️ Error in message sending: $e");
       }
    } else {
      log("❌ DEBUG: Conditions NOT met, skipping RTM message send");
      log("   - fromRemote: $fromRemote (should be false)");
      log("   - remoteUserId: $remoteUserId (should not be null)");
      log("   - previousStatus: $previousStatus (should not be idle or ended)");
    }
    
    // 2. Visual update & stop timers
    callStatus.value = CallStatus.ended;
    
    stopRinging();
    cancelTimeout();
    stopCallTimer();

    // 3. Navigation (after message is sent)
    // First, close any open snackbars or dialogs or keyboard
    if (Get.isSnackbarOpen) Get.closeAllSnackbars();
    if (Get.isDialogOpen ?? false) Get.back();
    FocusManager.instance.primaryFocus?.unfocus();

    final currentRoute = Get.currentRoute.toLowerCase();
    log("🔍 DEBUG: Current route = '$currentRoute'");
    log("🔍 DEBUG: Contains 'call'? ${currentRoute.contains('call')}");
    log("🔍 DEBUG: Contains 'incoming'? ${currentRoute.contains('incoming')}");
    
    if (currentRoute.contains('call') || currentRoute.contains('incoming')) {
      log("📱 Navigating back from call screen (Robust Pop)...");
      log("🔍 DEBUG: About to call Get.until...");
      
      try {
        Get.until((route) {
          final name = route.settings.name?.toLowerCase() ?? '';
          log("🔍 DEBUG: Checking route: '$name'");
          final shouldStop = !name.contains('call') && !name.contains('incoming');
          log("🔍 DEBUG: Should stop at this route? $shouldStop");
          return shouldStop;
        });
        log("✅ DEBUG: Get.until completed");
      } catch (e) {
        log("❌ DEBUG: Get.until failed with error: $e");
      }
      
      // Check if we're still on a call screen
      final afterRoute = Get.currentRoute.toLowerCase();
      log("🔍 DEBUG: After navigation, current route = '$afterRoute'");
      if (afterRoute.contains('call') || afterRoute.contains('incoming')) {
        log("🚨 WARNING: Still on call screen after Get.until!");
      }
    } else {
      log("ℹ️ Not on call screen, no navigation needed");
    }

    // 3. Leave channel (Async cleanup)
    try {
      if (rtcEngine != null) {
          await rtcEngine?.leaveChannel();
      }
    } catch(e) { log('❌ Leave error: $e'); }

    // 4. Cleanup AFTER navigation
    // We delay cleanup slightly to ensure the screen has popped before state resets
    // This prevents the "Initializing..." glitch (idle state) from showing on the closing screen
    Future.delayed(const Duration(milliseconds: 500), () {
        cleanup();
        log("✅ Cleanup completed (state reset to idle)");
    });
    
    log("✅ endCall() COMPLETED");
  }

  void cleanup() {
    // Only reset if we are conceptually done. 
    // If we were still on the screen, this would cause "Initializing..."
    callStatus.value = CallStatus.idle;
    isCallActive.value = false;
    currentCallId = null;
    currentChannelName = null;
    currentRtcToken = null;
    remoteUserId = null;
    remoteUid.value = 0;
    localUid.value = 0;
    callDuration.value = 0;
    
    isVideoMuted.value = false;
    isAudioMuted.value = false;
    isSpeakerOn.value = false;
    isFrontCamera.value = true;
  }

  // ===========================================================================
  // Agora RTC Logic
  // ===========================================================================

  Future<void> joinRTCChannel() async {
    try {
      if (rtcEngine == null) {
        rtcEngine = createAgoraRtcEngine();
        await rtcEngine!.initialize(RtcEngineContext(
          appId: rtmService.appId, // Access via instance
          channelProfile: ChannelProfileType.channelProfileCommunication,
        ));
        
        // Event Handlers
        rtcEngine!.registerEventHandler(
          RtcEngineEventHandler(
            onJoinChannelSuccess: (RtcConnection connection, int elapsed) {
              log("✅ RTC Joined Channel: ${connection.channelId}");
              localUid.value = connection.localUid ?? 0;
            },
            onUserJoined: (RtcConnection connection, int remoteUid, int elapsed) {
              log("👤 RTC User Joined: $remoteUid");
              this.remoteUid.value = remoteUid;
              
              // If we were waiting (connecting/ringing), now we are connected
              if (callStatus.value == CallStatus.connecting || callStatus.value == CallStatus.ringing) {
                log("✅ Remote user joined - cancelling timeout and setting connected");
                cancelTimeout();  // ✅ Cancel the no_answer timeout!
                callStatus.value = CallStatus.connected;
                startCallTimer();
              }
            },
            onUserOffline: (RtcConnection connection, int remoteUid, UserOfflineReasonType reason) {
              log("❌ RTC User Offline Event");
              log("   - Remote UID: $remoteUid");
              log("   - Reason: $reason");
              log("   - Current status: ${callStatus.value}");
              log("   - Expected remote UID: ${this.remoteUid.value}");
              
              // Only end call if it's the expected remote user
              if (remoteUid == this.remoteUid.value) {
                log("❌ Expected user went offline, ending call...");
                endCall(reason: 'user_offline');
              } else {
                log("ℹ️ Different user went offline, ignoring");
              }
            },
          ),
        );
      }
      
      // Enable Video if needed
      if (currentCallType == CallType.video) {
        await rtcEngine!.enableVideo();
        await rtcEngine!.startPreview();
      } else {
        await rtcEngine!.enableAudio();
      }
      
      await rtcEngine!.joinChannel(
        token: currentRtcToken!,
        channelId: currentChannelName!,
        uid: 0, // 0 lets Agora assign UID
        options: const ChannelMediaOptions(
           clientRoleType: ClientRoleType.clientRoleBroadcaster,
           publishMicrophoneTrack: true,
           publishCameraTrack: true, // Auto-managed based on enableVideo
           autoSubscribeAudio: true,
           autoSubscribeVideo: true,
        ),
      );
      
    } catch (e) {
      log("❌ Join RTC Error: $e");
      rethrow;
    }
  }
  
  // Controls
  void toggleMute() {
    isAudioMuted.value = !isAudioMuted.value;
    rtcEngine?.muteLocalAudioStream(isAudioMuted.value);
  }
  
  void toggleVideo() {
    isVideoMuted.value = !isVideoMuted.value;
    rtcEngine?.muteLocalVideoStream(isVideoMuted.value);
  }
  
  void toggleSpeaker() {
    isSpeakerOn.value = !isSpeakerOn.value;
    rtcEngine?.setEnableSpeakerphone(isSpeakerOn.value);
  }
  
  void switchCamera() {
    rtcEngine?.switchCamera();
    isFrontCamera.value = !isFrontCamera.value;
  }
  
  RtcEngine? get engine => rtcEngine;
  String get formattedDuration {
     final duration = callDuration.value;
     final minutes = (duration ~/ 60).toString().padLeft(2, '0');
     final seconds = (duration % 60).toString().padLeft(2, '0');
     return "$minutes:$seconds";
  }


  // ===========================================================================
  // Helpers
  // ===========================================================================

  void _startRinging() {
    log("🎵 Attempting to Play Ringtone: assets/jsons/romantic_ringtone.mp3");
    try {
      FlutterRingtonePlayer().play(
        fromAsset: ImageConstants.romanticRingtone,
        looping: true, 
        volume: 1.0, 
        asAlarm: false, // Changed to false to avoid Attribute Error
        android: AndroidSounds.ringtone, // Use system ringtone as backup/primary context
        ios: IosSounds.glass, 
      );
      log("🎵 Ringtone command sent.");
    } catch (e) {
      log("❌ Ringtone Error: $e");
    }
  }

  void stopRinging() {
    FlutterRingtonePlayer().stop();
  }

  void startCallTimeout({required int seconds, required VoidCallback onTimeout}) {
    timeoutTimer?.cancel();
    timeoutTimer = Timer(Duration(seconds: seconds), onTimeout);
  }

  void cancelTimeout() {
    timeoutTimer?.cancel();
  }

  void startCallTimer() {
    callDuration.value = 0;
    callTimer?.cancel();
    callTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      callDuration.value++;
    });
  }

  void stopCallTimer() {
    callTimer?.cancel();
  }

  Future<void> sendIncomingCallNotification({
    required List<String> fcmTokens,
    required String callerName,
    required Map<String, dynamic> inviteData,
  }) async {
    try {
      // Construct inner data for redirection_id (as expected by main.dart)
      final innerData = {
        'caller_id': inviteData['caller_id'],
        'caller_name': callerName,
        'caller_image': inviteData['caller_image'],
        'call_type': inviteData['call_type'],
        'channel_name': inviteData['channel_name'],
        'token': inviteData['rtc_token'],
      };

      // Encode to JSON then Base64
      final jsonString = jsonEncode(innerData);
      final base64Data = base64Encode(utf8.encode(jsonString));

      // Construct Payload matching API Schema (data inside notification)
      final body = {
        "fcm_tokens": fcmTokens,
        "notification": {
          "android_channel_id": "call_channel", // Matches main.dart channel
          "android_priority": "high",
          // "android_sound": "default", // Removed to allow Channel Ringtone
          "body": "Incoming call from $callerName",
          "data": {
            "redirection_type": "incoming_call",
            "redirection_id": base64Data,
          },
          "image": inviteData['caller_image'] ?? "",
          "ios_badge": 1,
          "ios_sound": "default",
          "title": "Incoming Call"
        }
      };
      
      log("📤 Sending FCM Notification Payload: ${jsonEncode(body)}"); // DEBUG LOG
      log("🎯 Target Tokens: $fcmTokens");

      final response = await apiService.post(
        APIConstant.sendNotificationAPIEP,
        data: body,
      );
      log("🔔 FCM Data Notification Sent. Response: $response");
      log("🔔 Sent to ${fcmTokens.length} devices");
    } catch (e, stack) {
      log("❌ Failed to send FCM notification: $e");
      log("❌ Stack: $stack");
    }
  }

  Future<void> sendCallEndNotification({
    required List<String> fcmTokens,
    required String messageType,
    required String callId,
    required String callerName,
    required String callerId, // Add caller ID for navigation
    required String callType, // ✅ Add call type (audio/video)
  }) async {
    try {
      log("📤 Sending FCM $messageType notification to ${fcmTokens.length} devices");
      
      final body = {
        "fcm_tokens": fcmTokens,
        "notification": {
          "android_channel_id": "call_channel",
          "android_priority": "high",
          "click_action": "FLUTTER_NOTIFICATION_CLICK", // Make notification tappable
          "title": '',
          "body": '',
          "data": {
            "redirection_type": "call_ended",
            "call_id": callId,
            "caller_name": callerName,
            "caller_id": callerId,
            "call_type": callType, // ✅ Include call type in payload
          },
          "image": "",
          "ios_badge": 1,
          "ios_sound": "default",
        }
      };

      final response = await apiService.post(
        APIConstant.sendNotificationAPIEP,
        data: body,
      );
      log("✅ FCM $messageType notification sent. Response: $response");
    } catch (e) {
      log("❌ Failed to send FCM $messageType notification: $e");
    }
  }
}
