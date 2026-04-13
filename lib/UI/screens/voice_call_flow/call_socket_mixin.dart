import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:math' show pow, min;
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';
import 'package:web_socket_channel/web_socket_channel.dart';


mixin CallSocketMixin on GetxController {
  RxBool isCallSocketConnected = false.obs;
  Timer? callReconnectTimer;
  Timer? callPingTimer;
  int callReconnectAttempts = 0;
  static const int maxReConnectAttempts = 5;

  WebSocketChannel? callChannel;
  StreamSubscription? callSubscription;

  final Set<String> processedCallIds = {};

  void initCallSocket() async {
    try {
      await closeCallSocket();

      final token = await SharedPreferenceService.getAuthToken;
      log("🔌 Connecting to call socket...");

      callChannel = WebSocketChannel.connect(
        Uri.parse("wss://api.nehodating.com/api/v1/ws/calls?token=$token"),
      );

      setupCallPingPong();

      callSubscription = callChannel!.stream.listen(
        (data) {
          isCallSocketConnected.value = true;
          callReconnectAttempts = 0;
          handleCallSocketMessage(data);
        },
        onError: (error) {
          log("❌ Call socket error: $error");
          isCallSocketConnected.value = false;
          attemptCallReconnect();
        },
        onDone: () {
          log("⚠️ Call socket closed");
          isCallSocketConnected.value = false;
          attemptCallReconnect();
        },
        cancelOnError: false,
      );

      isCallSocketConnected.value = true;
      log("✅ Call WebSocket connected");

      Future.delayed(Duration(milliseconds: 500), () {
        if (isCallSocketConnected.value) {
          final pingMessage = jsonEncode({'type': 'ping'});
          callChannel!.sink.add(pingMessage);
        }
      });
    } catch (e, stackTrace) {
      log("❌ Call socket init error: $e");
      log("Stack: $stackTrace");
      isCallSocketConnected.value = false;
      attemptCallReconnect();
    }
  }

  void setupCallPingPong() {
    callPingTimer?.cancel();

    callPingTimer = Timer.periodic(Duration(seconds: 30), (timer) {
      if (callChannel != null && isCallSocketConnected.value) {
        try {
          final pingMessage = jsonEncode({'type': 'ping'});
          callChannel!.sink.add(pingMessage);
        } catch (e) {
          log("❌ Call ping error: $e");
          isCallSocketConnected.value = false;
          attemptCallReconnect();
        }
      }
    });
  }

  void attemptCallReconnect() {
    if (callReconnectAttempts >= maxReConnectAttempts) {
      log("❌ Max call reconnection attempts reached");
      return;
    }

    callReconnectTimer?.cancel();

    final delay = Duration(
      seconds: min(pow(2, callReconnectAttempts).toInt(), 30),
    );
    log("🔄 Reconnecting call socket in ${delay.inSeconds}s");

    callReconnectTimer = Timer(delay, () {
      callReconnectAttempts++;
      initCallSocket();
    });
  }

  void handleCallSocketMessage(dynamic data) {
    try {
      final message = jsonDecode(data);
      final type = message['type'];

      log("📞 Received call socket message: $type");

      switch (type) {
        case 'incoming_call':
          handleIncomingCall(message);
          break;
        case 'call_cancelled':
          handleCallCancelled(message);
          break;
        case 'call_accepted':
          handleCallAccepted(message);
          break;
        case 'call_rejected':
          handleCallRejected(message);
          break;
        case 'call_ended':
          handleCallEnded(message);
          break;
        case 'pong':
          log("🏓 Pong received");
          break;
        default:
          log("⚠️ Unknown call message type: $type");
      }
    } catch (e) {
      log("❌ Error handling call socket message: $e");
    }
  }

  void handleIncomingCall(Map<String, dynamic> message);
  void handleCallCancelled(Map<String, dynamic> message);
  void handleCallAccepted(Map<String, dynamic> message);
  void handleCallRejected(Map<String, dynamic> message);
  void handleCallEnded(Map<String, dynamic> message);

  void sendCallResponse(String callId, String action) {
    if (callChannel != null && isCallSocketConnected.value) {
      final message = jsonEncode({'type': action, 'call_id': callId});
      callChannel!.sink.add(message);
      log("📤 Sent call response: $action for call: $callId");
    }
  }

  Future<void> closeCallSocket() async {
    try {
      callPingTimer?.cancel();
      callReconnectTimer?.cancel();

      await callSubscription?.cancel();
      await callChannel?.sink.close();

      callSubscription = null;
      callChannel = null;

      isCallSocketConnected.value = false;

      log("🔌 Call socket closed");
    } catch (e) {
      log("⚠️ Error closing call socket: $e");
    }
  }

  void disposeCallSocketResources() {
    closeCallSocket();
    processedCallIds.clear();
  }
}
