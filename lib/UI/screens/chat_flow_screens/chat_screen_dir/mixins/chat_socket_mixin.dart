import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:math' show pow, min;
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';
import 'package:web_socket_channel/web_socket_channel.dart';



mixin ChatSocketMixin on GetxController {
  RxBool isSocketConnected = false.obs;
  Timer? reconnectTimer;
  Timer? pingTimer;
  int reconnectAttempts = 0;
  static const int maxReconnectAttempts = 5;

  WebSocketChannel? messageChannel;
  StreamSubscription? messageSubscription;

  final Set<String> processedMessageIds = {};
  final Map<String, DateTime> processedMessageTimestamps = {};
  static const int maxProcessedCache = 500;
  static const Duration cacheExpireDuration = Duration(hours: 24);

  String get conversationId;

  void addToProcessedCache(String messageId) {
    processedMessageTimestamps[messageId] = DateTime.now();

    if (processedMessageTimestamps.length > maxProcessedCache) {
      final now = DateTime.now();
      processedMessageTimestamps.removeWhere((id, timestamp) {
        return now.difference(timestamp) > cacheExpireDuration;
      });

      if (processedMessageTimestamps.length > maxProcessedCache) {
        final sortedEntries = processedMessageTimestamps.entries.toList()..sort((a, b) => a.value.compareTo(b.value));

        final toRemove = sortedEntries.take(100).map((e) => e.key).toList();
        toRemove.forEach(processedMessageTimestamps.remove);
      }
    }
  }

  bool isProcessed(String messageId) {
    final timestamp = processedMessageTimestamps[messageId];
    if (timestamp == null) return false;

    if (DateTime.now().difference(timestamp) > cacheExpireDuration) {
      processedMessageTimestamps.remove(messageId);
      return false;
    }

    return true;
  }

  void initMessageSocket() async {
    try {
      await closeSocket();

      final token = await SharedPreferenceService.getAuthToken;

      log("🔌 Connecting to message socket...");

      messageChannel = WebSocketChannel.connect(Uri.parse("wss://api.nehodating.com/api/v1/ws/messages/$conversationId?token=$token"));

      setupPingPong();

      messageSubscription = messageChannel!.stream.listen(
            (data) {
          isSocketConnected.value = true;
          reconnectAttempts = 0;
          handleSocketMessage(data);
        },
        onError: (error) {
          log("❌ Socket error: $error");
          isSocketConnected.value = false;
          attemptReconnect();
        },
        onDone: () {
          log("⚠️ Socket closed");
          isSocketConnected.value = false;
          attemptReconnect();
        },
        cancelOnError: false,
      );

      isSocketConnected.value = true;
      log("✅ WebSocket connected");

      Future.delayed(Duration(milliseconds: 500), () {
        if (isSocketConnected.value) {
          final pingMessage = jsonEncode({'type': 'ping'});
          messageChannel!.sink.add(pingMessage);
        }
      });
    } catch (e, stackTrace) {
      log("❌ Socket init error: $e");
      log("Stack: $stackTrace");
      isSocketConnected.value = false;
      attemptReconnect();
    }
  }

  void setupPingPong() {
    pingTimer?.cancel();

    pingTimer = Timer.periodic(Duration(seconds: 30), (timer) {
      if (messageChannel != null && isSocketConnected.value) {
        try {
          final pingMessage = jsonEncode({'type': 'ping'});
          messageChannel!.sink.add(pingMessage);
        } catch (e) {
          log("❌ Ping error: $e");
          isSocketConnected.value = false;
          attemptReconnect();
        }
      }
    });
  }

  void attemptReconnect() {
    if (reconnectAttempts >= maxReconnectAttempts) {
      log("❌ Max reconnection attempts reached");
      return;
    }

    reconnectTimer?.cancel();

    final delay = Duration(seconds: min(pow(2, reconnectAttempts).toInt(), 30));
    log("🔄 Reconnecting in ${delay.inSeconds}s");

    reconnectTimer = Timer(delay, () {
      reconnectAttempts++;
      initMessageSocket();
    });
  }

  void handleSocketMessage(dynamic data);

  void sendTypingIndicator(bool isTyping) {
    if (messageChannel != null) {
      final message = jsonEncode({'type': 'typing', 'is_typing': isTyping});
      messageChannel!.sink.add(message);
    }
  }
  void removeFromProcessedCache(String messageId) {
    processedMessageTimestamps.remove(messageId);
    processedMessageIds.remove(messageId);

  }
  void checkSocketHealth() {
    if (!isSocketConnected.value) {
      log("⚠️ Socket disconnected, reconnecting...");
      initMessageSocket();
    }
  }

  Future<void> closeSocket() async {
    try {
      pingTimer?.cancel();
      reconnectTimer?.cancel();

      await messageSubscription?.cancel();
      await messageChannel?.sink.close();

      messageSubscription = null;
      messageChannel = null;

      isSocketConnected.value = false;

      log("🔌 Socket closed");
    } catch (e) {
      log("⚠️ Error closing socket: $e");
    }
  }

  void disposeSocketResources() {
    sendTypingIndicator(false);
    messageSubscription?.cancel();
    messageChannel?.sink.close();
    log("🔌 Socket disconnected");
    closeSocket();
    processedMessageIds.clear();
  }
}