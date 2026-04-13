
import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/models/responses/conversations_list_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/matual_matches_data_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

enum ChatActionType {
  none,
  block,
  unblock,
  addFavorite,
  removeFavorite,
  clearChat,
  deleteChat,
  mute,
  unmute,
  pin,
  unpin,
}

class ChatHomeScreenController extends GetxController
    with GetTickerProviderStateMixin {
  final IUserAuthenticationAPIRepository authenticationAPIRepository;

  ChatHomeScreenController({required this.authenticationAPIRepository});

  final Rx<TextEditingController> searchPersonController =
      TextEditingController().obs;
  final Rx<FocusNode> searchPersonFocusNode = FocusNode().obs;
  int selectedTab = 0;
  RxBool emptyMatches = false.obs;
  RxBool emptyMassages = false.obs;
  RxString token = "".obs;
  final Map<int, SlidableController> slidableControllers = {};
  final RxInt activeIndex = (-1).obs;
  final RxInt allListLength = 0.obs;
  Rx<DraggableScrollableController> slinkyController =
      DraggableScrollableController().obs;
  RxBool isAtMin = true.obs;
  RxBool isAtMax = false.obs;
  RxBool mutualMatchesLoader = true.obs;
  MutualMatchesResponseModel? getMutualMatchesDataResponseModel;
  Rx<MutualMatchesResponseModel> afterAPIGetMutualMatchesDataResponseModel =
      MutualMatchesResponseModel().obs;
  RxBool conversationsListLoader = false.obs;
  ConversationsListResponseModel? getConversationsListDataResponseModel;
  Rx<ConversationsListResponseModel>
  afterAPIGetConversationsListDataResponseModel =
      ConversationsListResponseModel().obs;
  RxBool muteConversationLoader = false.obs;
  RxMap<String, dynamic> afterAPIMuteConversationResponseModel =
      <String, dynamic>{}.obs;
  Map<String, dynamic>? muteConversationResponseModel;
  RxBool unMuteConversationLoader = false.obs;
  RxMap<String, dynamic> afterAPIUnMuteConversationResponseModel =
      <String, dynamic>{}.obs;
  Map<String, dynamic>? unMuteConversationResponseModel;
  RxBool pinConversationLoader = false.obs;
  RxMap<String, dynamic> afterAPIPinConversationResponseModel =
      <String, dynamic>{}.obs;
  Map<String, dynamic>? pinConversationResponseModel;
  RxBool unPinConversationLoader = false.obs;
  RxMap<String, dynamic> afterAPIUnPinConversationResponseModel =
      <String, dynamic>{}.obs;
  Map<String, dynamic>? unPinConversationResponseModel;
  RxBool addFavoritesLoader = false.obs;
  RxMap<String, dynamic> afterAPIAddFavoritesResponseModel =
      <String, dynamic>{}.obs;
  Map<String, dynamic>? addFavoritesResponseModel;
  RxBool removeFavoritesLoader = false.obs;
  RxMap<String, dynamic> afterAPIRemoveFavoritesResponseModel =
      <String, dynamic>{}.obs;
  Map<String, dynamic>? removeFavoritesResponseModel;
  RxBool unMatchLoader = false.obs;

  RxMap<String, dynamic> afterAPIUnMatchResponseModel = <String, dynamic>{}.obs;
  Map<String, dynamic>? unMatchResponseModel;

  RxString nextCursor = ''.obs;
  RxBool isLoadingMore = false.obs;
  RxBool hasMoreConversations = true.obs;
  late ScrollController conversationsScrollController;

  WebSocketChannel? conversationChannel;
  StreamSubscription? conversationSubscription;
  Timer? reconnectTimer;
  int reconnectAttempts = 0;
  static const int maxReconnectAttempts = 5;

  void initConversationSocket() async {
    try {
      final token = await SharedPreferenceService.getAuthToken;

      log("🔌 Connecting to conversation socket... (Attempt ${reconnectAttempts + 1})");
      log("🔑 Token: ${token.substring(0, 20)}...");

      conversationChannel = WebSocketChannel.connect(
        Uri.parse(
          "wss://api.nehodating.com/api/v1/ws/conversations?token=$token",
        ),
      );

      log("✅ Socket channel created");
      reconnectAttempts = 0; // Reset on successful connection

      conversationSubscription = conversationChannel!.stream.listen(
            (data) {
          log("📨 Socket raw data: $data");

          try {
            final decoded = jsonDecode(data as String);
            log("✅ Decoded: ${jsonEncode(decoded)}");

            final messageType = decoded['type'] ?? decoded['event_type'];
            log("📌 Message type: $messageType");

            handleSocketMessage(messageType, decoded);
          } catch (e, stackTrace) {
            log("❌ Decode error: $e");
            log("Stack: $stackTrace");
          }
        },
        onError: (error) {
          log("❌ Socket error: $error");
          handleReconnect();
        },
        onDone: () {
          log("⚠️ Socket closed. Attempting reconnect...");
          handleReconnect();
        },
      );
    } catch (e, stackTrace) {
      log("❌ Socket init error: $e");
      log("Stack: $stackTrace");
      handleReconnect();
    }
  }

  void handleReconnect() {
    if (reconnectAttempts >= maxReconnectAttempts) {
      log("❌ Max reconnection attempts reached. Stopping reconnect.");
      return;
    }

    reconnectAttempts++;
    final delay = Duration(seconds: 2 * reconnectAttempts); // Exponential backoff

    log("🔄 Reconnecting in ${delay.inSeconds}s (attempt $reconnectAttempts/$maxReconnectAttempts)");

    reconnectTimer?.cancel();
    reconnectTimer = Timer(delay, initConversationSocket);
  }

  void handleSocketMessage(String? messageType, Map<String, dynamic> data) {
    switch (messageType) {
      case 'new_message':
        handleNewMessage(data);
        break;

      case 'message_read':
        handleMessageRead(data);
        break;

      case 'conversation_muted':
        handleConversationMuted(data);
        break;

      case 'conversation_unmuted':
        handleConversationUnmuted(data);
        break;

      case 'conversation_pinned':
        handleConversationPinned(data);
        break;

      case 'conversation_unpinned':
        handleConversationUnpinned(data);
        break;

      case 'conversation_favorited':
        handleConversationFavorite(data);
        break;

      case 'conversation_unfavorited':
        handleConversationUnfavorite(data);
        break;

      case 'conversation_deleted':
      case 'conversation_unmatched':
        handleConversationDeleted(data);
        break;

      case 'conversation_update':
        handleConversationUpdate(data);
        break;

      case 'user_online':
        handleUserOnline(data);
        break;

      case 'user_offline':
        handleUserOffline(data);
        break;

      default:
        log("⚠️ Unknown message type: $messageType. Refreshing list...");
        getConversationsListDataAPI(context: Get.context!);
    }
  }

  void handleNewMessage(Map<String, dynamic> data) {
    log("💬 New message received");

    final conversationId = data['conversation_id'];
    final messageText =
        data['message']?['message_text'] ?? data['last_message_text'];
    final timestamp = data['message']?['sent_at'] ?? data['last_message_at'];
    final senderId = data['message']?['sender_id'] ?? data['last_message_sender_id'];

    log("Conversation ID: $conversationId");
    log("Message: $messageText");

    final conversations = getConversationsListDataResponseModel?.conversations;
    if (conversations == null || conversations.isEmpty) {
      log("⚠️ No conversations loaded. Refreshing...");
      getConversationsListDataAPI(context: Get.context!);
      return;
    }

    final index = conversations.indexWhere(
          (c) => c.conversationId == conversationId,
    );

    if (index != -1) {
      final old = conversations[index];

      // Only increment unread if message is from other user
      final newUnreadCount = senderId != old.userId
          ? (old.unreadCount ?? 0) + 1
          : old.unreadCount ?? 0;

      final updated = old.copyWith(
        unreadCount: newUnreadCount,
        lastMessageText: messageText,
        lastMessageAt: timestamp,
      );

      // Move to top
      conversations.removeAt(index);
      conversations.insert(0, updated);

      log("✅ Conversation updated and moved to top");
      allListLength.value = conversations.length;
      update();
    } else {
      log("⚠️ Conversation not found. Refreshing list...");
      getConversationsListDataAPI(context: Get.context!);
    }
  }

  void handleMessageRead(Map<String, dynamic> data) {
    log("✅ Message marked as read");

    final conversationId = data['conversation_id'];
    final conversations = getConversationsListDataResponseModel?.conversations;
    if (conversations == null) return;

    final index = conversations.indexWhere(
          (c) => c.conversationId == conversationId,
    );

    if (index != -1) {
      conversations[index] = conversations[index].copyWith(unreadCount: 0);
      log("✅ Unread count reset locally");
      update();
    }
  }

  void handleConversationMuted(Map<String, dynamic> data) {
    log("🔇 Conversation muted");
    updateConversationProperty(data['conversation_id'], isMuted: true);
  }

  void handleConversationUnmuted(Map<String, dynamic> data) {
    log("🔔 Conversation unmuted");
    updateConversationProperty(data['conversation_id'], isMuted: false);
  }

  void handleConversationPinned(Map<String, dynamic> data) {
    log("📌 Conversation pinned");
    updateConversationProperty(data['conversation_id'], isPinned: true);
  }

  void handleConversationUnpinned(Map<String, dynamic> data) {
    log("📍 Conversation unpinned");
    updateConversationProperty(data['conversation_id'], isPinned: false);
  }

  void handleConversationFavorite(Map<String, dynamic> data) {
    log("⭐ Conversation favorite");
    updateConversationProperty(data['conversation_id'], isFavorite: true);
  }

  void handleConversationUnfavorite(Map<String, dynamic> data) {
    log("☆ Conversation unfavorited");
    updateConversationProperty(data['conversation_id'], isFavorite: false);
  }

  void handleConversationDeleted(Map<String, dynamic> data) {
    log("🗑️ Conversation deleted");

    final conversationId = data['conversation_id'];
    final conversations = getConversationsListDataResponseModel?.conversations;

    if (conversations != null) {
      conversations.removeWhere((c) => c.conversationId == conversationId);
      allListLength.value = conversations.length;
      update();
    }
  }

  void handleUserOnline(Map<String, dynamic> data) {
    log("🟢 User came online");
    final userId = data['user_id'];
    updateUserOnlineStatus(userId, true);
  }

  void handleUserOffline(Map<String, dynamic> data) {
    log("⚪ User went offline");
    final userId = data['user_id'];
    final lastSeen = data['last_seen'];
    updateUserOnlineStatus(userId, false, lastSeen: lastSeen);
  }

  void updateConversationProperty(
      String? conversationId, {
        bool? isMuted,
        bool? isPinned,
        bool? isFavorite,
      }) {
    if (conversationId == null) return;

    final conversations = getConversationsListDataResponseModel?.conversations;
    if (conversations == null) return;

    final index = conversations.indexWhere(
          (c) => c.conversationId == conversationId,
    );

    if (index != -1) {
      conversations[index] = conversations[index].copyWith(
        isMuted: isMuted,
        isPinned: isPinned,
        isFavorite: isFavorite,
      );
      update();
    }
  }

  void updateUserOnlineStatus(String? userId, bool isOnline, {String? lastSeen}) {
    if (userId == null) return;

    final conversations = getConversationsListDataResponseModel?.conversations;
    if (conversations == null) return;

    for (int i = 0; i < conversations.length; i++) {
      if (conversations[i].otherUserId == userId) {
        conversations[i].otherUserIsOnline = isOnline;
        if (lastSeen != null) {
          conversations[i].otherUserLastSeen = lastSeen;
        }
      }
    }
    update();
  }

  void handleConversationUpdate(Map<String, dynamic> data) {
    log("🔄 Conversation update received");
    log("Data: ${jsonEncode(data)}");

    // Full refresh for complex updates
    getMutualMatchesDataAPI(context: Get.context!);
    getConversationsListDataAPI(context: Get.context!);
  }

  updateData() async {
    log("📊 Loading initial data...");

    await getMutualMatchesDataAPI(context: Get.context!);
    await getConversationsListDataAPI(context: Get.context!);

    log("✅ Initial data loaded");
  }

  SlidableController getController(int index) {
    return slidableControllers.putIfAbsent(index, () {
      final controller = SlidableController(this);
      controller.animation.addListener(() {

        if (controller.animation.value > 0) {
          activeIndex.value = index;
        } else if (activeIndex.value == index) {
          activeIndex.value = -1;
        }
      });
      return controller;
    });
  }


  RxBool shouldReloadOnReturn = false.obs;
  DateTime? lastApiCallTime;
  RxBool isReturningFromChat = false.obs;

  RxList<ChatActionType> actionsPerformed = <ChatActionType>[].obs;

  void markActionPerformed(ChatActionType action) {
    log("🔔 Action performed: ${action.name}");

    if (!actionsPerformed.contains(action)) {
      actionsPerformed.add(action);
    }

    shouldReloadOnReturn.value = true;

    log(
      "📝 Actions to process: ${actionsPerformed.map((e) => e.name).toList()}",
    );
  }

  bool get needsReloadAfterChatScreen {
    final reloadActions = [
      ChatActionType.block,
      ChatActionType.unblock,
      ChatActionType.addFavorite,
      ChatActionType.removeFavorite,
      ChatActionType.clearChat,
      ChatActionType.deleteChat,
    ];

    return actionsPerformed.any((action) => reloadActions.contains(action));
  }

  void clearActions() {
    actionsPerformed.clear();
    shouldReloadOnReturn.value = false;
    log("🧹 Actions cleared");
  }

  Future<void> smartReload() async {
    log("📊 Should reload flag: ${shouldReloadOnReturn.value}");
    log("📊 Returning from chat: ${isReturningFromChat.value}");
    log(
      "📊 Actions performed: ${actionsPerformed.map((e) => e.name).toList()}",
    );
    log("📊 Needs reload: $needsReloadAfterChatScreen");
    log("📊 Last API call: $lastApiCallTime");

    if (isReturningFromChat.value && needsReloadAfterChatScreen) {
      log("✅ Reloading: Important actions performed in chat");
      await refreshChatData();
      clearActions();
      isReturningFromChat.value = false;
      return;
    }

    if (isReturningFromChat.value && !needsReloadAfterChatScreen) {
      log("⏭️ Skipping reload: No important actions (only mute/pin/etc)");
      clearActions();
      isReturningFromChat.value = false;
      return;
    }

    if (lastApiCallTime != null) {
      final timeSinceLastCall = DateTime.now().difference(lastApiCallTime!);
      if (timeSinceLastCall.inMinutes >= 5) {
        log("✅ Reloading: ${timeSinceLastCall.inMinutes} minutes passed");
        await refreshChatData();
        clearActions();
        return;
      }
    }

    if (lastApiCallTime == null) {
      log("✅ Reloading: First time load");
      await refreshChatData();
      return;
    }

    log("⏭️ Skipping reload - data is fresh");
  }

  Future<void> refreshChatData() async {
    try {
      await getMutualMatchesDataAPI(context: Get.context!);
      await getConversationsListDataAPI(context: Get.context!);

      lastApiCallTime = DateTime.now();
      log("✅ Chat data refreshed at ${lastApiCallTime!.toIso8601String()}");
    } catch (e, stackTrace) {
      log("❌ Refresh error: $e");
      log("Stack: $stackTrace");
    }
  }

  List<Conversation> get searchedAndFilteredChatList {
    List<Conversation> baseList;

    final allConversations =
        getConversationsListDataResponseModel?.conversations ?? [];

    switch (selectedTab) {
      case 1: // Unread
        baseList = allConversations
            .where((c) => (c.unreadCount ?? 0) > 0)
            .toList();
        break;

      case 2: // Favorite
        baseList = allConversations.where((c) => c.isFavorite == true).toList();
        break;

      default: // All
        baseList = allConversations;
    }

    final searchQuery = searchPersonController.value.text.trim().toLowerCase();

    if (searchQuery.isEmpty) {
      return baseList;
    }

    return baseList.where((conversation) {
      final userName = (conversation.otherUserName ?? '').toLowerCase();
      final lastMessage = (conversation.lastMessageText ?? '').toLowerCase();

      return userName.contains(searchQuery) ||
          lastMessage.contains(searchQuery);
    }).toList();
  }

  getMutualMatchesDataAPI({required BuildContext context}) async {
    mutualMatchesLoader.value = true;
    update();
    getMutualMatchesDataResponseModel = await authenticationAPIRepository
        .getMutualMatchesDataRepo(context: context);
    if (getMutualMatchesDataResponseModel != null) {
      afterAPIGetMutualMatchesDataResponseModel.value =
      getMutualMatchesDataResponseModel!;
      if (afterAPIGetMutualMatchesDataResponseModel.value.matches != null &&
          afterAPIGetMutualMatchesDataResponseModel.value.matches!.isNotEmpty) {
        mutualMatchesLoader.value = false;
        emptyMatches.value = false;
        update();
      } else {
        mutualMatchesLoader.value = false;
        emptyMatches.value = true;
        update();
      }
    } else {
      mutualMatchesLoader.value = false;
      emptyMatches.value = true;
      update();
    }
  }

  void onScroll() {
    if (!conversationsScrollController.hasClients) {
      return;
    }

    final position = conversationsScrollController.position;

    if (position.pixels >= position.maxScrollExtent - 100) {
      if (!isLoadingMore.value &&
          hasMoreConversations.value &&
          nextCursor.value.isNotEmpty) {
        loadMoreConversations();
      }
    }
  }

  Future<void> loadMoreConversations() async {
    if (isLoadingMore.value ||
        !hasMoreConversations.value ||
        nextCursor.value.isEmpty) {
      return;
    }

    log("📄 Loading more conversations with cursor: ${nextCursor.value}");

    isLoadingMore.value = true;
    update();

    try {
      final moreConversations = await authenticationAPIRepository
          .getConversationsListDataRepo(
        context: Get.context!,
        cursor: nextCursor.value,
        limit: 20,
      );

      if (moreConversations != null &&
          moreConversations.conversations != null) {
        final newConversations = moreConversations.conversations!;

        log("✅ Received ${newConversations.length} conversations");

        if (newConversations.isEmpty) {
          hasMoreConversations.value = false;
          log("✅ No more conversations to load");
        } else {
          nextCursor.value = moreConversations.nextCursor ?? '';
          hasMoreConversations.value = moreConversations.hasMore ?? false;

          getConversationsListDataResponseModel?.conversations?.addAll(
            newConversations,
          );

          allListLength.value =
              getConversationsListDataResponseModel?.conversations?.length ?? 0;

          log("✅ Loaded ${newConversations.length} more conversations");
          log(
            "📊 Total conversations: ${allListLength.value}",
          );
        }
      } else {
        hasMoreConversations.value = false;
        log("⚠️ Null response from API");
      }
    } catch (e, stackTrace) {
      log("❌ Error loading more conversations: $e");
      log("Stack: $stackTrace");
    }
    isLoadingMore.value = false;
    update();
  }

  Future<void> getConversationsListDataAPI({
    required BuildContext context,
  }) async {
    conversationsListLoader.value = true;
    nextCursor.value = '';
    hasMoreConversations.value = true;
    update();

    getConversationsListDataResponseModel = await authenticationAPIRepository
        .getConversationsListDataRepo(context: context, cursor: '', limit: 20);

    if (getConversationsListDataResponseModel != null) {
      afterAPIGetConversationsListDataResponseModel.value =
      getConversationsListDataResponseModel!;

      nextCursor.value =
          getConversationsListDataResponseModel?.nextCursor ?? '';
      hasMoreConversations.value =
          getConversationsListDataResponseModel?.hasMore ?? false;
      allListLength.value =
          getConversationsListDataResponseModel!.conversations?.length ?? 0;

      log("✅ Initial load complete");
      log("📊 Loaded: ${allListLength.value} conversations");

      if (afterAPIGetConversationsListDataResponseModel.value.conversations !=
          null &&
          afterAPIGetConversationsListDataResponseModel
              .value
              .conversations!
              .isNotEmpty) {
        conversationsListLoader.value = false;
        emptyMassages.value = false;
      } else {
        conversationsListLoader.value = false;
        emptyMassages.value = true;
        hasMoreConversations.value = false;
      }

      update();
    } else {
      conversationsListLoader.value = false;
      emptyMassages.value = true;
      hasMoreConversations.value = false;
      update();
    }
  }

  muteConversationAPI({
    required BuildContext context,
    required String conversationId,
  }) async {
    muteConversationLoader.value = true;

    // ✅ Optimistic update
    updateConversationProperty(conversationId, isMuted: true);

    muteConversationResponseModel = await authenticationAPIRepository
        .muteConversationCallRepo(
      context: context,
      conversationId: conversationId,
      muteConversationCallRequestModel: {"duration": "1_week"},
    );

    if (muteConversationResponseModel != null) {
      afterAPIMuteConversationResponseModel.value =
      muteConversationResponseModel!;
      muteConversationLoader.value = false;
      markActionPerformed(ChatActionType.mute);
      update();
    } else {
      // ✅ Revert on failure
      updateConversationProperty(conversationId, isMuted: false);
      muteConversationLoader.value = false;
      update();
    }
  }

  unMuteConversationAPI({
    required BuildContext context,
    required String conversationId,
  }) async {
    unMuteConversationLoader.value = true;

    // ✅ Optimistic update
    updateConversationProperty(conversationId, isMuted: false);

    unMuteConversationResponseModel = await authenticationAPIRepository
        .unMuteConversationCallRepo(
      context: context,
      conversationId: conversationId,
    );

    if (unMuteConversationResponseModel != null) {
      afterAPIUnMuteConversationResponseModel.value =
      unMuteConversationResponseModel!;
      unMuteConversationLoader.value = false;
      markActionPerformed(ChatActionType.unmute);
      update();
    } else {
      // ✅ Revert on failure
      updateConversationProperty(conversationId, isMuted: true);
      unMuteConversationLoader.value = false;
      update();
    }
  }

  pinConversationAPI({
    required BuildContext context,
    required String conversationId,
  }) async {
    pinConversationLoader.value = true;

    // ✅ Optimistic update
    updateConversationProperty(conversationId, isPinned: true);

    pinConversationResponseModel = await authenticationAPIRepository
        .pinConversationCallRepo(
      context: context,
      conversationId: conversationId,
    );

    if (pinConversationResponseModel != null) {
      afterAPIPinConversationResponseModel.value =
      pinConversationResponseModel!;
      pinConversationLoader.value = false;
      markActionPerformed(ChatActionType.pin);
      update();
    } else {
      // ✅ Revert on failure
      updateConversationProperty(conversationId, isPinned: false);
      pinConversationLoader.value = false;
      update();
    }
  }

  unPinConversationAPI({
    required BuildContext context,
    required String conversationId,
  }) async {
    unPinConversationLoader.value = true;

    // ✅ Optimistic update
    updateConversationProperty(conversationId, isPinned: false);

    unPinConversationResponseModel = await authenticationAPIRepository
        .unPinConversationCallRepo(
      context: context,
      conversationId: conversationId,
    );

    if (unPinConversationResponseModel != null) {
      afterAPIUnPinConversationResponseModel.value =
      unPinConversationResponseModel!;
      unPinConversationLoader.value = false;
      markActionPerformed(ChatActionType.unpin);
      update();
    } else {
      // ✅ Revert on failure
      updateConversationProperty(conversationId, isPinned: true);
      unPinConversationLoader.value = false;
      update();
    }
  }


  addFavoritesConversationAPI({
    required BuildContext context,
    required String conversationId,
  }) async {
    addFavoritesLoader.value = true;
    update();

    addFavoritesResponseModel = await authenticationAPIRepository
        .addFavoritesConversationCallRepo(
          context: context,
          conversationId: conversationId,
        );
    if (addFavoritesResponseModel != null) {
      afterAPIAddFavoritesResponseModel.value = addFavoritesResponseModel!;
      addFavoritesLoader.value = false;

      update();
    } else {
      addFavoritesLoader.value = false;
      update();
    }
  }

  removeFavoritesAPI({
    required BuildContext context,
    required String conversationId,
  }) async {
    removeFavoritesLoader.value = true;
    update();
    removeFavoritesResponseModel = await authenticationAPIRepository
        .removeFavoritesConversationCallRepo(
          context: context,
          conversationId: conversationId,
        );
    if (removeFavoritesResponseModel != null) {
      afterAPIRemoveFavoritesResponseModel.value =
          removeFavoritesResponseModel!;
      removeFavoritesLoader.value = false;

      update();
    } else {
      removeFavoritesLoader.value = false;
      update();
    }
  }

  void deleteChatById(String? conversationId, context) {
    if (conversationId == null) return;

    getConversationsListDataResponseModel?.conversations?.removeWhere(
      (c) => c.conversationId == conversationId,
    );

    update();
    unMatchConversationAPI(context: context, conversationId: conversationId);
  }

  List<Conversation> get filteredChatList {
    final list = getConversationsListDataResponseModel?.conversations ?? [];

    switch (selectedTab) {
      case 1:
        return list.where((c) => (c.unreadCount ?? 0) > 0).toList();

      case 2:
        return list.where((c) => c.isFavorite == true).toList();

      default:
        return list;
    }
  }

  final List<String> muteNotificationTimeList = [
    AppConstants.muteNotificationTime1.tr,
    AppConstants.muteNotificationTime2.tr,
    AppConstants.muteNotificationTime3.tr,
  ];

  final RxList<String> muteNotificationTimeSelected = <String>[].obs;

  void updateMuteNotificationTime(String value) {
    muteNotificationTimeSelected.assignAll([value]);
  }

  unMatchConversationAPI({
    required BuildContext context,
    required String conversationId,
  }) async {
    unMatchLoader.value = true;
    update();

    unMatchResponseModel = await authenticationAPIRepository
        .unMatchConversationCallRepo(
          context: context,
          conversationId: conversationId,
        );

    if (unMatchResponseModel != null) {
      afterAPIUnMatchResponseModel.value = unMatchResponseModel!;

      log(
        "afterAPIUnMatchResponseModel : ${jsonEncode(afterAPIUnMatchResponseModel)}",
      );

      unMatchLoader.value = false;
      markActionPerformed(ChatActionType.deleteChat);
      update();
    } else {
      unMatchLoader.value = false;
      update();
    }
  }

  Future<void> toggleMuteById(
    String conversationId,
    BuildContext context,
  ) async {
    final list = getConversationsListDataResponseModel?.conversations;
    if (list == null) return;

    final index = list.indexWhere((c) => c.conversationId == conversationId);

    if (index == -1) return;

    final item = list[index];
    list[index] = item.copyWith(isMuted: !(item.isMuted ?? false));
    update();
    if (item.isMuted == true) {
      await unMuteConversationAPI(
        context: context,
        conversationId: conversationId,
      );
    } else {
      await muteConversationAPI(
        context: context,
        conversationId: conversationId,
      );
    }
  }

  Future<void> togglePinById(
    String conversationId,
    BuildContext context,
  ) async {
    final list = getConversationsListDataResponseModel?.conversations;
    if (list == null) return;

    final index = list.indexWhere((c) => c.conversationId == conversationId);

    if (index == -1) return;

    final item = list[index];
    if (item.isPinned == true) {
      // Currently pinned -> unpin it
      list[index] = item.copyWith(isPinned: false);
      update();
      await unPinConversationAPI(
        context: context,
        conversationId: conversationId,
      );
    } else {
      // Currently unpinned -> pin it
      list[index] = item.copyWith(isPinned: true);
      update();
      await pinConversationAPI(
        context: context,
        conversationId: conversationId,
      );
    }
    // list[index] = item.copyWith(isPinned: !(item.isPinned ?? false));
    //
    // update();
    // if (item.isPinned == true) {
    //   await unPinConversationAPI(
    //     context: context,
    //     conversationId: conversationId,
    //   );
    // } else {
    //   await pinConversationAPI(
    //     context: context,
    //     conversationId: conversationId,
    //   );
    // }
  }

  Future<void> toggleFavoriteById(
    String conversationId,
    BuildContext context,
  ) async {
    final list = getConversationsListDataResponseModel?.conversations;
    if (list == null) return;

    final index = list.indexWhere((c) => c.conversationId == conversationId);

    if (index == -1) return;

    final item = list[index];
    list[index] = item.copyWith(isFavorite: !(item.isFavorite ?? false));

    update();
    if (item.isFavorite == true) {
      await removeFavoritesAPI(
        context: context,
        conversationId: conversationId,
      );
    } else {
      await addFavoritesConversationAPI(
        context: context,
        conversationId: conversationId,
      );
    }
  }

  void deleteChat(int index) {
    getConversationsListDataResponseModel?.conversations?.removeAt(index);
    update();
  }

  void markAsRead(int index) {
    final list = getConversationsListDataResponseModel?.conversations;
    if (list == null) return;

    final old = list[index];

    list[index] = old.copyWith(unreadCount: 0);
    update();
  }

  void markAsUnread(int index) {
    final list = getConversationsListDataResponseModel?.conversations;
    if (list == null) return;

    list[index] = list[index].copyWith(unreadCount: 1);

    update();
  }

  List<Conversation> searchChats(String query) {
    if (query.isEmpty) return filteredChatList;

    return filteredChatList.where((c) {
      return (c.otherUserName ?? '').toLowerCase().contains(
            query.toLowerCase(),
          ) ||
          (c.lastMessageText ?? '').toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    smartReload();
    log("🚀 ChatHomeScreenController initialized");

    conversationsScrollController = ScrollController();
    conversationsScrollController.addListener(onScroll);
    getToken();
    updateData();
    initConversationSocket();
    slinkyController.value.addListener(() {
      if (slinkyController.value.size < 0.62) {
        isAtMin.value = true;
        isAtMax.value = false;
        update();
      }
      if (slinkyController.value.size > 0.9) {
        isAtMin.value = false;
        isAtMax.value = true;
        update();
      }
    });

    searchPersonController.value.addListener(() {
      update();
    });
  }

  getToken() async {
    token.value = await SharedPreferenceService.getAuthToken;
  }

  @override
  void onClose() {
    conversationSubscription?.cancel();
    conversationChannel?.sink.close();
    log("🔌 Socket disconnected");
    conversationSubscription?.cancel();
    conversationChannel?.sink.close();
    log("🔌 Socket disconnected");

    for (final controller in slidableControllers.values) {
      controller.dispose();
    }
    conversationsScrollController.dispose();

    searchPersonController.value.dispose();
    searchPersonFocusNode.value.dispose();
    slinkyController.value.removeListener(() {});

    super.onClose();
  }

  void selectTab(int index) {
    selectedTab = index;
    update();
  }
}

extension ConversationCopy on Conversation {
  Conversation copyWith({
    int? unreadCount,
    bool? isPinned,
    bool? isFavorite,
    bool? isMuted,
    String? lastMessageText,        // ✅ Add this
    dynamic lastMessageAt,          // ✅ Add this
  }) {
    return Conversation(
      id: id,
      conversationId: conversationId,
      userId: userId,
      otherUserId: otherUserId,
      otherUserName: otherUserName,
      otherUserUsername: otherUserUsername,
      otherUserPhotoUrl: otherUserPhotoUrl,
      otherUserIsOnline: otherUserIsOnline,
      otherUserLastSeen: otherUserLastSeen,
      lastMessageText: lastMessageText ?? this.lastMessageText,    // ✅ Add this
      lastMessageType: lastMessageType,
      lastMessageSenderId: lastMessageSenderId,
      lastMessageAt: lastMessageAt ?? this.lastMessageAt,          // ✅ Add this
      messages: messages,
      unreadCount: unreadCount ?? this.unreadCount,
      isMuted: isMuted ?? this.isMuted,
      isFavorite: isFavorite ?? this.isFavorite,
      isPinned: isPinned ?? this.isPinned,
      mutedUntil: mutedUntil,
      isBlocked: isBlocked,
      isUnmatched: isUnmatched,
      lastReadMessageId: lastReadMessageId,
      lastReadAt: lastReadAt,
      clearedAt: clearedAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

class ChatTimeFormatter {
  static String format(String? apiDate) {
    if (apiDate == null || apiDate.isEmpty) return "";

    final DateTime messageTime = DateTime.parse(apiDate).toLocal();
    final DateTime now = DateTime.now();

    final Duration diff = now.difference(messageTime);

    if (isSameDay(now, messageTime)) {
      return DateFormat('hh:mm a').format(messageTime);
    }

    if (isYesterday(now, messageTime)) {
      return "Yesterday";
    }

    if (diff.inDays < 7) {
      return "Last week";
    }

    return DateFormat('dd MMM yyyy').format(messageTime);
  }

  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  static bool isYesterday(DateTime now, DateTime date) {
    final yesterday = DateTime(now.year, now.month, now.day - 1);
    return isSameDay(yesterday, date);
  }
}



