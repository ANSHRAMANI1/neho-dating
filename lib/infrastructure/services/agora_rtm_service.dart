import 'dart:convert';
import 'dart:developer';
import 'package:agora_rtm/agora_rtm.dart' as rtm;
import 'package:get/get.dart';
import 'package:neho_app/UI/screens/voice_call_flow/call_controller.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AgoraRTMService extends GetxService {
  rtm.RtmClient? _client;

  final RxBool isConnected = false.obs;
  String? _currentUserId;

  // Use App ID from .env or fallback
  String get appId => dotenv.get('AGORA_APP_ID', fallback: 'fe809c2f15384012b9d85d866db7462c');

  Future<AgoraRTMService> init() async {
    // RTM 2.x requires initialization to be done after Flutter engine is ready
    // We'll defer client creation to the login() method
    log("✅ AgoraRTMService initialized (client will be created on login)");
    return this;
  }

  Future<void> _createClient(String userId) async {
    try {
      log("🚀 Initializing Agora RTM 2.x...");
      log("🚀 App ID Length: ${appId.length}");
      log("🚀 User ID: $userId");

      // Use the correct RTM() function for agora_rtm 2.x
      // Explicitly try-catch this specific call
      try {
        log("⏳ Calling rtm.RTM() (Timeout: 5s)...");
        final (status, client) = await rtm.RTM(
          appId,
          userId,
          config: rtm.RtmConfig(areaCode: {rtm.RtmAreaCode.glob}),
        ).timeout(const Duration(seconds: 5), onTimeout: () {
          throw Exception("RTM Factory TIMEOUT - Native SDK hanged!");
        });

        if (status.error) {
          log("❌ RTM Factory Error: ${status.reason} (Code: ${status.errorCode})");
          throw Exception("Failed to create RTM client: ${status.reason}");
        }

        _client = client;
        _setupEventListeners();
        log("✅ Agora RTM Client (2.x) created successfully for user: $userId");

      } catch (innerError, stack) {
        log("❌ RTM Factory Exception (Inner): $innerError");
        log("❌ Stack Trace: $stack");
        
        // Check for specific NotInitializedError types if possible
        if (innerError.toString().contains("NotInitializedError")) {
           log("⚠️ The RTM SDK says 'NotInitializedError'. This implies the internal engine failed to load or App ID is rejected immediately.");
        }
        rethrow;
      }

    } catch (e) {
      log("❌ RTM Client Creation Error (Outer): $e");
      rethrow;
    }
  }

  void _setupEventListeners() {
    _client?.addListener(
      // Message Event
        message: (rtm.MessageEvent event) {
          log("📩 RTM RAW EVENT: $event");
          
          if (event.message != null) {
            String payload = "";
            try {
              // Attempt to retrieve text content safely
              // Depending on SDK version, it might be .text, .stringData, or strictly typed
              final dynamic msg = event.message;
              log("📩 RTM Message Type: ${msg.runtimeType}");
              
              if (msg is String) {
                 payload = msg;
              } else {
                 payload = msg.text ?? msg.stringData ?? "";
              }
              log("📩 RTM Message Payload: $payload");
            } catch (e) {
              log("❌ Error extracting RTM payload: $e");
            }

            // Try to find the sender ID safely
            String senderId = "unknown";
            try {
              final dynamic e = event;
              senderId = e.publisherId ?? e.peerId ?? e.senderId ?? "unknown";
              log("📩 RTM Sender ID: $senderId");
            } catch(_) {}

            if (payload.isNotEmpty) {
              _handleMessage(payload, senderId);
            } else {
               log("⚠️ Empty RTM payload received");
            }
          } else {
             log("⚠️ RTM Event received but message is null");
          }
        },
        // Connection State Event
        linkState: (rtm.LinkStateEvent event) {
          log("🔌 RTM Connection State: ${event.currentState}, Reason: ${event.reason}");
          isConnected.value = (event.currentState == rtm.RtmLinkState.connected);
        },
        // Token Event
        token: (rtm.TokenEvent event) {
          log("⚠️ RTM Token Expiring/Expired: ${event.toString()}");
        }
    );
  }

  // Login
  Future<void> login(String userId, {String? token}) async {
    if (isConnected.value && _currentUserId == userId) return;

    try {
      // Re-create client if User ID changes (e.g. initialized as 'unknown')
      if (_client != null && _currentUserId != userId) {
        log("🔄 RTM User Changed ($userId). Re-initializing...");
        await logout();
        try {
          await _client?.release();
        } catch (e) {
          log("⚠️ RTM Release Warning: $e");
        }
        _client = null;
      }

      if (_client == null) {
        _currentUserId = userId;
        await _createClient(userId);
      }

      final (status, response) = await _client!.login(token ?? "");

      if (!status.error) {
        log("✅ RTM Logged in as $userId");
        _currentUserId = userId;
        isConnected.value = true;
      } else {
        log("❌ RTM Login Failed: ${status.reason}");
        if (status.reason.toString().contains("Invalid token") || status.reason.toString().contains("invalid token")) {
          log("🚨 CRITICAL: 'Invalid Token' Error Detected!");
          log("   -> You have 'App Certificate' ENABLED in Agora Console.");
          log("   -> You MUST provide a valid RTM Token to login.");
          log("   -> FIX: Generate a temp RTM token from Agora Console and hardcode it in 'login()' for testing.");
        }
        isConnected.value = false;
      }
    } catch (e) {
      log("❌ RTM Login Error: $e");
      isConnected.value = false;
    }
  }

  Future<void> logout() async {
    try {
      await _client?.logout();
      isConnected.value = false;
      _currentUserId = null;
      log("✅ RTM Logged out");
    } catch (e) {
      log("❌ RTM Logout Error: $e");
    }
  }

  // Publish (Send Message) -> Replaces sendMessageToPeer
  Future<void> sendMessage(String peerId, Map<String, dynamic> data) async {
    try {
      if (!isConnected.value) {
        log("⚠️ Cannot send RTM message: Not connected");
        return;
      }

      final jsonString = jsonEncode(data);

      // RTM 2.x Publish
      // We publish to the USER channel (effectively p2p)
      final (status, response) = await _client!.publish(
        peerId, // channelName (for p2p, use userId as channel or dedicated user channel)
        jsonString,
        channelType: rtm.RtmChannelType.user, // Important: RtmChannelType.user for p2p
      );

      if (status.error) {
        log("❌ RTM Send Failed: ${status.reason}");
      } else {
        log("📤 RTM Sent to $peerId: $jsonString");
      }

    } catch (e) {
      log("❌ RTM Send Error: $e");
      rethrow;
    }
  }

  void _handleMessage(dynamic messageData, String peerId) {
    // messageData could be String or Binary in 2.x, usually we send String json
    try {
      String text = "";
      if (messageData is String) {
        text = messageData;
      } else if (messageData is List<int>) {
        text = utf8.decode(messageData); // If bytes
      } else {
        text = messageData.toString();
      }

      final json = jsonDecode(text);

      if (Get.isRegistered<CallController>()) {
        log("✅ Delegating RTM message to CallController");
        Get.find<CallController>().handleRTMMessage(json, peerId);
      } else {
        log("⚠️ CallController not registered! Message ignored. Ensure CallController is initialized.");
      }
    } catch (e) {
      log("❌ RTM Parse Error: $e");
    }
  }
}
