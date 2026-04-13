import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/screens/chat_flow_screens/chat_home_screen_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/models/responses/agora_token_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/conversations_detail_response_model.dart' hide Message;
import 'package:neho_app/infrastructure/models/responses/conversations_list_response_model.dart';
import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/message_send_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/messages_list_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/send_notification_response_model.dart';
import 'package:permission_handler/permission_handler.dart';
import 'chat_screen_widgets.dart';


import 'mixins/chat_audio_mixin.dart';
import 'mixins/chat_video_mixin.dart';
import 'mixins/chat_socket_mixin.dart';
import 'mixins/chat_media_picker_mixin.dart';

class ChatMessage {
  final String id;
  final String? text;
  final bool isSender;
  final DateTime timestamp;
  final MessageType type;
  final String? filePath;
  final List<String>? attachments;
  final String? fileName;
  final int? audioDuration;

  final bool isReply;
  final String? replyToMessageId;
  final String? replyToText;

  final UploadStatus? uploadStatus;

  final String? thumbnailPath;
  final int? videoDuration;

  final bool isSystemMessage;

  PlayerController? playerController;

  ChatMessage({
    required this.id,
    this.text,
    required this.isSender,
    required this.timestamp,
    required this.type,
    this.filePath,
    this.attachments,
    this.fileName,
    this.audioDuration,
    this.playerController,
    this.isReply = false,
    this.replyToMessageId,
    this.replyToText,
    this.uploadStatus,
    this.thumbnailPath,
    this.videoDuration,
    this.isSystemMessage = false,
  });

  ChatMessage copyWith({UploadStatus? uploadStatus, String? filePath}) {
    return ChatMessage(
      id: id,
      text: text,
      isSender: isSender,
      timestamp: timestamp,
      type: type,
      filePath: filePath ?? this.filePath,
      attachments: attachments,
      fileName: fileName,
      audioDuration: audioDuration,
      playerController: playerController,
      isReply: isReply,
      replyToMessageId: replyToMessageId,
      replyToText: replyToText,
      thumbnailPath: thumbnailPath,
      videoDuration: videoDuration,
      uploadStatus: uploadStatus ?? this.uploadStatus,
      isSystemMessage: isSystemMessage,
    );
  }
}

enum UploadStatus {
  uploading,
  completed,
  failed,
}

enum MessageType { text, audio, image, video, file, mixed }



class ChatScreenController extends GetxController
    with GetTickerProviderStateMixin, ChatAudioMixin, ChatVideoMixin, ChatSocketMixin, ChatMediaPickerMixin {

  IUserAuthenticationAPIRepository authenticationAPIRepository;

  ChatScreenController({required this.authenticationAPIRepository});

  ChatHomeScreenController? get chatHomeController {
    try {
      return Get.find<ChatHomeScreenController>();
    } catch (e) {
      log("⚠️ ChatHomeController not found: $e");
      return null;
    }
  }

  RxString beforeMessageId = ''.obs;
  RxBool hasMoreMessages = true.obs;
  RxBool isLoadingMoreMessages = false.obs;
  final Map<String, double> uploadProgressMap = {};

  RxList<ChatMessage> chatMessages = <ChatMessage>[].obs;

  RxBool isLoadingMore = false.obs;
  RxBool audioView = false.obs;

  late ScrollController scrollController;

  final TextEditingController messageController = TextEditingController();
  final TextEditingController editMessageController = TextEditingController();
  final TextEditingController replyMessageController = TextEditingController();

  FocusNode messageFocusNode = FocusNode();
  FocusNode editMessageFocusNode = FocusNode();

  TextEditingController get activeController {
    if (isMessageEditing.value) return editMessageController;
    if (replyEnable.value) return replyMessageController;
    return messageController;
  }

  @override
  String get conversationId => _conversationId;
  String _conversationId = "";

  RxBool block = false.obs;
  Conversation? item;
  UserDataModel? storedUserDataModel;

  RxBool replyEnable = false.obs;
  RxString replyingOfMessage = "".obs;
  RxString replyingOfMessageId = "".obs;
  RxBool sendMessagesLoader = false.obs;
  MessageSendResponseModel? getSendMessageResponseModel;
  Rx<MessageSendResponseModel> afterAPIGetSendMessageResponseModel = MessageSendResponseModel().obs;

  RxBool blockUserLoader = false.obs;
  Map<String, dynamic>? blockUserResponseModel;
  RxMap<String, dynamic> afterAPIBlockUserResponseModel = <String, dynamic>{}.obs;

  RxBool deleteMassageLoader = false.obs;
  Map<String, dynamic>? deleteMassageResponseModel;
  RxMap<String, dynamic> afterAPIDeleteMassageResponseModel = <String, dynamic>{}.obs;

  RxBool conversationsDetailLoader = false.obs;
  ConversationsDetailResponseModel? getConversationsDetailDataResponseModel;
  Rx<ConversationsDetailResponseModel> afterAPIGetConversationsDetailDataResponseModel = ConversationsDetailResponseModel().obs;

  RxBool getMessagesListLoader = false.obs;
  MessagesListResponseModel? getMessagesListDataResponseModel;
  Rx<MessagesListResponseModel> afterAPIGetMessagesListDataResponseModel = MessagesListResponseModel().obs;

  RxBool muteConversationLoader = false.obs;
  RxMap<String, dynamic> afterAPIMuteConversationResponseModel = <String, dynamic>{}.obs;
  Map<String, dynamic>? muteConversationResponseModel;

  RxBool unBlockUserLoader = false.obs;
  RxMap<String, dynamic> afterAPIUnBlockUserResponseModel = <String, dynamic>{}.obs;
  Map<String, dynamic>? unBlockUserResponseModel;

  RxBool unMuteConversationLoader = false.obs;
  RxMap<String, dynamic> afterAPIUnMuteConversationResponseModel = <String, dynamic>{}.obs;
  Map<String, dynamic>? unMuteConversationResponseModel;

  RxBool clearConversationLoader = false.obs;
  RxBool isMessageFocused = false.obs;

  RxBool isMessageEditing = false.obs;
  RxMap<String, dynamic> afterAPIClearConversationResponseModel = <String, dynamic>{}.obs;
  Map<String, dynamic>? clearConversationResponseModel;

  RxBool byChatHome = false.obs;
  RxBool hasAudioPermission = false.obs;
  RxBool hasVideoPermission = false.obs;

  @override
  void onInit() {
    scrollController = ScrollController();
    scrollController.addListener(onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (Get.arguments != null && Get.arguments["byChatHome"] != null) {
        byChatHome.value = true;
      }
      if (Get.arguments != null && Get.arguments["conversationId"] != null) {
        item = await Get.arguments["object"] as Conversation;
        block.value = item!.isBlocked!;
        _conversationId = await Get.arguments["conversationId"];
        if (Get.arguments["block"] == true) {
          ChatScreenBottomSheet.blockSheet(Get.context!);
        }


        await getConversationsDetailDataAPI(context: Get.context!, conversationId: _conversationId);


        await getMessagesListDataAPI(context: Get.context!, conversationId: _conversationId);
        await Future.delayed(Duration(milliseconds: 500));
        initMessageSocket();
      }
      Timer.periodic(Duration(seconds: 60), (timer) {
        checkSocketHealth();
      });
    });
    checkCallPermissions();
    initializeAudioControllers();

    messageFocusNode.addListener(() {
      isMessageFocused.value = messageFocusNode.hasFocus;
    });

    super.onInit();
  }
  @override
  void onReady() {
    super.onReady();
    checkCallPermissions();
  }


  void onScroll() {
    if (!scrollController.hasClients) return;

    final position = scrollController.position;

    if (position.pixels >= position.maxScrollExtent * 0.85) {
      if (!isLoadingMoreMessages.value && hasMoreMessages.value) {
        log("📜 Loading more messages...");
        loadMoreMessages();
      }
    }
  }

  Future<void> checkCallPermissions() async {
    try {
      final micStatus = await Permission.microphone.status;
      hasAudioPermission.value = micStatus.isGranted;

      final cameraStatus = await Permission.camera.status;
      hasVideoPermission.value = micStatus.isGranted && cameraStatus.isGranted;

      log("✅ Audio Permission: $hasAudioPermission");
      log("✅ Video Permission: $hasVideoPermission");
    } catch (e) {
      hasAudioPermission.value = false;
      hasVideoPermission.value = false;
    }
  }
  Future<void> loadMoreMessages() async {
    if (isLoadingMoreMessages.value || !hasMoreMessages.value) {
      return;
    }

    if (chatMessages.isEmpty) {
      return;
    }

    final oldestMessage = chatMessages.last;
    beforeMessageId.value = oldestMessage.id;

    log("📄 Loading messages before: ${oldestMessage.id}");

    isLoadingMoreMessages.value = true;
    update();

    try {
      final moreMessages = await authenticationAPIRepository.getMessagesListDataRepo(
        context: Get.context!,
        conversationId: _conversationId,
        beforeMessageId: beforeMessageId.value,
        limit: 20,
      );

      if (moreMessages != null && moreMessages.messages != null) {
        final newMessages = moreMessages.messages!;

        log("✅ Received ${newMessages.length} older messages");

        hasMoreMessages.value = moreMessages.hasMore ?? false;

        if (newMessages.isEmpty) {
          log("✅ No more messages");
        } else {
          getMessagesListDataResponseModel?.messages?.addAll(newMessages);

          for (var apiMessage in newMessages) {
            addMessageToChat(apiMessage, isOlderMessage: true);
          }

          log("📊 Total messages now: ${chatMessages.length}");
        }
      } else {
        hasMoreMessages.value = false;
      }
    } catch (e, stackTrace) {
      log("❌ Error loading more messages: $e");
      log("Stack: $stackTrace");
    }

    isLoadingMoreMessages.value = false;
    update();
  }

  @override
  void handleSocketMessage(dynamic data) {
    try {
      final decoded = jsonDecode(data as String);
      final messageType = decoded['type'] ?? decoded['event_type'];

      if (messageType == 'pong') {
        return;
      }

      switch (messageType) {
        case 'new_message':
          handleNewMessageSocket(decoded);
          break;

        case 'message_deleted':
          handleMessageDeletedSocket(decoded);
          break;

        case 'message_edited':
          handleMessageEditedSocket(decoded);
          break;

        case 'typing':
          handleTypingIndicator(decoded);
          break;

        case 'messages_read':
          handleMessagesRead(decoded);
          break;

        case 'read_receipt':
          handleReadReceipt(decoded);
          break;

        case 'conversation_updated':
          handleConversationUpdated(decoded);
          break;

        case 'messages_marked_read':
          handleMessagesMarkedRead(decoded);
          break;

        case 'user_blocked':
          handleUserBlocked(decoded);
          break;

        case 'user_unblocked':
          handleUserUnblocked(decoded);
          break;


        default:
          log("⚠️ Unknown message type: $messageType");
      }
    } catch (e, stackTrace) {
      log("❌ Socket message error: $e");
      log("Stack: $stackTrace");
    }
  }


  void handleUserBlocked(Map<String, dynamic> data) {
    if (data['conversation_id'] != conversationId) {
      log("Block event for another conversation, ignoring.");
      return;
    }
    try {

      String? myUserId = item?.userId; // Example


      String blockerId = data['blocker_user_id'] ?? "";
      bool amIBlocker = (blockerId == myUserId);

      block.value = true;

      if (getConversationsDetailDataResponseModel != null) {
        getConversationsDetailDataResponseModel!.isBlocked = true;

        getConversationsDetailDataResponseModel!.blockedByMe = amIBlocker;
      }

      if (item != null) {
        item!.isBlocked = true;
        item!.blockedByMe = amIBlocker;
      }

      // Refresh for GetBuilder/Obx
      update();
      log("✅ Block status updated. Blocked by me: $amIBlocker");
    } catch (e) {
      log("❌ Error handling user_blocked: $e");
    }

  }

  void handleUserUnblocked(Map<String, dynamic> data) {
    try {
      log("✅ User unblocked event received");


      block.value = false;

      if (getConversationsDetailDataResponseModel != null) {
        getConversationsDetailDataResponseModel!.isBlocked = false;
        getConversationsDetailDataResponseModel!.blockedByMe = false;
      }
      if (item != null) {
        item!.isBlocked = false;
        item!.blockedByMe = false;
      }

      update();
      log("✅ Unblock status updated");
    } catch (e) {
      log("❌ Error handling user_unblocked: $e");
    }
  }
  void handleNewMessageSocket(Map<String, dynamic> data) {
    try {
      final message = Message.fromJson(data['message']);
      final messageId = message.messageId ?? '';

      if (messageId.isEmpty) {
        return;
      }

      if (chatMessages.any((m) => m.id == messageId)) {
        processedMessageIds.add(messageId);
        return;
      }

      final existsInAPI = getMessagesListDataResponseModel?.messages?.any((m) => m.messageId == messageId) ?? false;

      if (existsInAPI) {
        processedMessageIds.add(messageId);
        return;
      }

      log("✅ New message: $messageId");

      processedMessageIds.add(messageId);

      getMessagesListDataResponseModel?.messages?.insert(0, message);

      addMessageToChat(message, isOlderMessage: false);

      chatMessages.refresh();
      update();

      if (scrollController.hasClients) {
        Future.delayed(Duration(milliseconds: 100), () {
          scrollController.animateTo(0, duration: Duration(milliseconds: 300), curve: Curves.easeOut);
        });
      }
    } catch (e, stackTrace) {
      log("❌ Error handling new message: $e");
      log("Stack: $stackTrace");
    }
  }

  void handleMessagesRead(Map<String, dynamic> data) {
    try {
      final messageIds = List<String>.from(data['message_ids'] ?? []);

      for (var messageId in messageIds) {
        final index = getMessagesListDataResponseModel?.messages?.indexWhere((m) => m.messageId == messageId);

        if (index != null && index != -1) {
          getMessagesListDataResponseModel?.messages?[index].readAt = data['read_at'] ?? DateTime.now().toIso8601String();
        }
      }

      update();
    } catch (e) {
      log("❌ Error handling messages_read: $e");
    }
  }

  void handleReadReceipt(Map<String, dynamic> data) {
    try {
      final messageId = data['message_id'];

      final index = getMessagesListDataResponseModel?.messages?.indexWhere((m) => m.messageId == messageId);

      if (index != null && index != -1) {
        getMessagesListDataResponseModel?.messages?[index].readAt = DateTime.now().toIso8601String();
      }

      update();
    } catch (e) {
      log("❌ Error handling read_receipt: $e");
    }
  }

  void handleMessagesMarkedRead(Map<String, dynamic> data) {
    try {
      final unreadCount = data['unread_count'] ?? 0;

      if (unreadCount == 0) {
        getMessagesListDataResponseModel?.messages?.forEach((msg) {
          if (msg.isSentByMe == false) {
            msg.readAt = DateTime.now().toIso8601String();
          }
        });
        update();
      }
    } catch (e) {
      log("❌ Error handling messages_marked_read: $e");
    }
  }

  void handleConversationUpdated(Map<String, dynamic> data) {
    try {
      if (data['update_type'] == 'metadata_changed') {
        update();
      }
    } catch (e) {
      log("❌ Error handling conversation_updated: $e");
    }
  }

  void handleMessageDeletedSocket(Map<String, dynamic> data) {
    try {
      final messageId = data['message_id'];

      getMessagesListDataResponseModel?.messages?.removeWhere((m) => m.messageId == messageId);

      chatMessages.removeWhere((m) => m.id == messageId);

      update();
      log("✅ Message deleted: $messageId");
    } catch (e) {
      log("❌ Error handling message deletion: $e");
    }
  }

  void handleMessageEditedSocket(Map<String, dynamic> data) {
    try {
      final messageId = data['message_id'];
      final newText = data['new_text'];

      final index = getMessagesListDataResponseModel?.messages?.indexWhere((m) => m.messageId == messageId);

      if (index != null && index >= 0) {
        getMessagesListDataResponseModel?.messages?[index].messageText = newText;
        getMessagesListDataResponseModel?.messages?[index].isEdited = true;
      }

      final chatIndex = chatMessages.indexWhere((m) => m.id == messageId);
      if (chatIndex >= 0) {
        final oldMessage = chatMessages[chatIndex];
        chatMessages[chatIndex] = ChatMessage(
          id: messageId,
          type: oldMessage.type,
          text: newText,
          filePath: oldMessage.filePath,
          fileName: oldMessage.fileName,
          attachments: oldMessage.attachments,
          timestamp: oldMessage.timestamp,
          isSender: oldMessage.isSender,
          audioDuration: oldMessage.audioDuration,
          isReply: oldMessage.isReply,
          replyToMessageId: oldMessage.replyToMessageId,
          replyToText: oldMessage.replyToText,
        );
      }

      chatMessages.refresh();
      update();
      log("✅ Message edited: $messageId");
    } catch (e) {
      log("❌ Error handling message edit: $e");
    }
  }

  RxBool isOtherUserTyping = false.obs;
  void handleTypingIndicator(Map<String, dynamic> data) {
    try {
      final isTyping = data['is_typing'] ?? false;
      final userId = data['user_id'];

      if (userId != item?.userId) {
        isOtherUserTyping.value = isTyping;
        update();
      }
    } catch (e) {
      log("❌ Error handling typing: $e");
    }
  }

  Future<void> onEnterChat() async {
    if (Get.arguments != null && Get.arguments["conversationId"] != null) {
      item = Get.arguments["object"];
      _conversationId = Get.arguments["conversationId"];

      if (Get.arguments["block"] == true) {
        ChatScreenBottomSheet.blockSheet(Get.context!);
      }

      await getConversationsDetailDataAPI(context: Get.context!, conversationId: _conversationId);

      await getMessagesListDataAPI(context: Get.context!, conversationId: _conversationId);
    }
  }

  Timer? typingTimer;
  void onMessageTextChanged(String text) {
    typingTimer?.cancel();

    if (text.isNotEmpty) {
      sendTypingIndicator(true);

      typingTimer = Timer(Duration(seconds: 2), () {
        sendTypingIndicator(false);
      });
    } else {
      sendTypingIndicator(false);
    }
  }

  void addMessageToChat(Message apiMessage, {bool isOlderMessage = false}) {
    MessageType messageType = MessageType.text;
    List<String>? attachments;
    String? filePath;
    String? fileName;
    int? audioDuration;
    String? thumbnailPath;
    int? videoDuration;
    bool isSystemMessage = false;
    if (apiMessage.messageType == "system") {
      messageType = MessageType.text;
      isSystemMessage = true;
    }
    else if (apiMessage.messageType == "text") {
      messageType = MessageType.text;
    } else if (apiMessage.messageType == "file" || apiMessage.messageType == "text+file") {
      if (apiMessage.attachments != null && apiMessage.attachments!.isNotEmpty) {
        final firstFile = apiMessage.attachments!.first;
        final fileUrl = firstFile.fileUrl ?? '';

        if (fileUrl.contains('.m4a') ||
            fileUrl.contains('.mp3') ||
            fileUrl.contains('.wav') ||
            fileUrl.contains('.aac') ||
            fileUrl.contains('.opus') ||
            fileUrl.contains('.ogg')) {
          messageType = MessageType.audio;
          filePath = fileUrl;
          fileName = firstFile.fileName;
        } else if (fileUrl.contains('.jpg') ||
            fileUrl.contains('.png') ||
            fileUrl.contains('.jpeg') ||
            fileUrl.contains('.gif') ||
            fileUrl.contains('.webp')) {
          messageType = MessageType.image;
          attachments = apiMessage.attachments!.map((f) => f.fileUrl ?? '').where((url) => url.isNotEmpty).toList().cast<String>();
        } else if (fileUrl.contains('.mp4') ||
            fileUrl.contains('.mov') ||
            fileUrl.contains('.avi') ||
            fileUrl.contains('.mkv') ||
            fileUrl.contains('.webm')) {
          messageType = MessageType.video;
          attachments = apiMessage.attachments!
              .where((f) => f.fileUrl != null && f.fileUrl!.isNotEmpty)
              .map((f) => f.fileUrl!)
              .toList()
              .cast<String>();
          filePath = attachments.isNotEmpty ? attachments.first : fileUrl;
          fileName = firstFile.fileName;

          if (fileUrl.startsWith('http') && !videoThumbnailCache.containsKey(fileUrl)) {
            generateVideoThumbnail(fileUrl).then((thumb) {
              if (thumb != null) {
                videoThumbnailCache[fileUrl] = thumb;
                update();
              }
            });
          }

          thumbnailPath = videoThumbnailCache[fileUrl];
          videoDuration = videoDurationCache[fileUrl];
        } else {
          messageType = MessageType.file;
          filePath = fileUrl;
          fileName = firstFile.fileName;
        }
      }
    }

    final chatMessage = ChatMessage(
      id: apiMessage.messageId ?? DateTime.now().millisecondsSinceEpoch.toString(),
      type: messageType,
      text: apiMessage.messageText,

      filePath: filePath,
      fileName: fileName,
      attachments: attachments,
      thumbnailPath: thumbnailPath,
      videoDuration: videoDuration,
      timestamp: DateTime.parse(apiMessage.sentAt ?? DateTime.now().toIso8601String()),
      isSender: apiMessage.isSentByMe ?? false,
      audioDuration: audioDuration,
      isReply: apiMessage.replyTo != null,
      replyToMessageId: apiMessage.replyTo?.messageId,
      replyToText: apiMessage.replyTo?.messageText,
      isSystemMessage: isSystemMessage,
    );

    final existingIndex = chatMessages.indexWhere((m) => m.id == chatMessage.id);
    if (existingIndex != -1) {

      chatMessages[existingIndex] = chatMessage;
    } else {

      if (isOlderMessage) {
        chatMessages.add(chatMessage);
      } else {
        chatMessages.insert(0, chatMessage);
      }
    }
  }




  void loadMessagesFromAPI() {
    if (getMessagesListDataResponseModel?.messages != null) {
      chatMessages.removeWhere((m) => m.id.startsWith('temp_'));
      // final existingIds = chatMessages.map((m) => m.id).toSet();


      for (var apiMessage in getMessagesListDataResponseModel!.messages!.reversed) {
        // if (!existingIds.contains(apiMessage.messageId)) {
          addMessageToChat(apiMessage);
        // }
      }
      chatMessages.refresh();
      update();
    }
  }

  Future<void> forceRefreshMessages() async {
    log("🔄 Force refreshing messages");
    await getMessagesListDataAPI(context: Get.context!, conversationId: _conversationId);
  }

  Future<void> sendMessage() async {
    try {
      String? textContent = activeController.text.trim();
      bool hasText = textContent.isNotEmpty;
      bool hasAudio = recordedFilePath.value.isNotEmpty && !audioRecording.value;
      bool hasPhotos = uploadedPhotos.isNotEmpty;
      bool hasVideos = uploadedVideos.isNotEmpty;
      bool hasFiles = uploadedFiles.isNotEmpty;

      if (!hasText && !hasAudio && !hasPhotos && !hasVideos && !hasFiles) {
        return;
      }

      if (hasVideos) {
        for (var video in uploadedVideos) {
          final tempMessageId = 'temp_${DateTime.now().millisecondsSinceEpoch}_${video.path.hashCode}';

          final optimisticMessage = ChatMessage(
            id: tempMessageId,
            type: MessageType.video,
            text: hasText ? textContent : null,
            filePath: video.path,
            thumbnailPath: videoThumbnailCache[video.path],
            videoDuration: videoDurationCache[video.path],
            timestamp: DateTime.now(),
            isSender: true,
            uploadStatus: UploadStatus.uploading,
          );

          chatMessages.insert(0, optimisticMessage);
          log("✅ Added optimistic video");
        }

        chatMessages.refresh();
        update();

        if (scrollController.hasClients) {
          scrollController.animateTo(0, duration: Duration(milliseconds: 300), curve: Curves.easeOut);
        }
      }

      String apiMessageType = 'text';
      List<String> filePaths = [];

      if (hasAudio) {
        apiMessageType = 'file';
        filePaths.add(recordedFilePath.value);

      } else if (hasPhotos || hasVideos || hasFiles || hasAudio) {
        if (hasText) {
          apiMessageType = 'text+file';
        } else {
          apiMessageType = 'file';
        }

        filePaths.addAll(uploadedPhotos.map((photo) => photo.path));
        filePaths.addAll(uploadedVideos.map((video) => video.path));
        filePaths.addAll(uploadedFiles.map((file) => file.path ?? ''));
      }

      final videosToUpload = List<XFile>.from(uploadedVideos);
      final textToSend = hasText ? textContent : null;
      final replyToIdToSend = replyEnable.value ? replyingOfMessageId.value : null;

      await clearInputs();

      if (hasVideos && !hasPhotos && !hasAudio && !hasFiles) {
        log("📹 Uploading videos in background");
        uploadVideosInBackground(videos: videosToUpload, text: textToSend, replyToId: replyToIdToSend);
      } else {
        await sendMessageDataAPI(
          context: Get.context!,
          conversationId: _conversationId,
          messageType: apiMessageType,
          messageText: textToSend,
          filePaths: filePaths.isNotEmpty ? filePaths : null,
          replyToId: replyToIdToSend,
        );
        if (hasAudio) {
          await clearAudioInputs();
        }
        log("✅ Message sent");
      }
    } catch (e, stackTrace) {
      log("❌ Send message error: $e");
      log("Stack: $stackTrace");
    }
  }

  Future<void> uploadVideosInBackground({required List<XFile> videos, String? text, String? replyToId}) async {
    try {
      List<String> filePaths = videos.map((v) => v.path).toList();

      await sendMessageDataAPI(
        context: Get.context!,
        conversationId: _conversationId,
        messageType: text != null && text.isNotEmpty ? "text+file" : "file",
        messageText: text,
        filePaths: filePaths,
        replyToId: replyToId,
      );

      log("✅ Video upload complete");

      chatMessages.removeWhere((m) => m.id.startsWith('temp_') && m.uploadStatus == UploadStatus.uploading);

      chatMessages.refresh();
      update();
    } catch (e) {
      log("❌ Background upload error: $e");

      for (var i = 0; i < chatMessages.length; i++) {
        if (chatMessages[i].uploadStatus == UploadStatus.uploading) {
          chatMessages[i] = chatMessages[i].copyWith(uploadStatus: UploadStatus.failed);
        }
      }

      chatMessages.refresh();
      update();
    }
  }

  void retryVideoUpload(ChatMessage message) {
    if (message.filePath == null) return;

    final index = chatMessages.indexWhere((m) => m.id == message.id);
    if (index != -1) {
      chatMessages[index] = message.copyWith(uploadStatus: UploadStatus.uploading);
      update();
    }

    uploadVideosInBackground(videos: [XFile(message.filePath!)], text: message.text);
  }

  Future<void> pickVideoFromCamera() async {
    try {
      final XFile? video = await picker.pickVideo(source: ImageSource.camera, maxDuration: const Duration(minutes: 5));

      if (video != null) {
        Get.dialog(
          PopScope(
            canPop: false,
            child: Container(
              color: Colors.black54,
              child: Center(
                child: Card(
                  margin: EdgeInsets.all(20),
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(
                          strokeWidth: 3,
                        ),
                        SizedBox(height: 20),
                        Obx(() => Text(
                          compressionStatus.value,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        )),
                        SizedBox(height: 12),
                        Obx(() => isCompressingVideo.value
                            ? LinearProgressIndicator(
                          value: videoCompressProgress.value,
                          minHeight: 6,
                        )
                            : SizedBox.shrink()
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          barrierDismissible: false,
        );

        String? compressedPath;
        try {
          compressedPath = await compressVideo(video.path);
        } catch (e) {
          log("❌ Compression failed: $e");
          compressedPath = null;
        }

        final videoPath = compressedPath ?? video.path;

        final thumbnail = await generateVideoThumbnail(videoPath);
        final duration = await getVideoDuration(videoPath);

        if (Get.isDialogOpen ?? false) Get.back();

        uploadedVideos.add(XFile(videoPath));

        if (thumbnail != null) {
          videoThumbnailCache[videoPath] = thumbnail;
        }
        if (duration != null) {
          videoDurationCache[videoPath] = duration;
        }

        sendButton.value = true;
        fileTypeInput.value = false;
        update();

        log("✅ Video added");
      }
    } catch (e) {
      if (Get.isDialogOpen ?? false) Get.back();
      log("❌ Camera video error: $e");
      Get.snackbar('Error', 'Failed to record video');
    }
  }

  Future<void> pickVideoFromGallery() async {
    try {
      final XFile? video = await picker.pickVideo(source: ImageSource.gallery);

      if (video != null) {
        Get.dialog(
          PopScope(
            canPop: false,
            child: Container(
              color: Colors.black54,
              child: Center(
                child: Card(
                  margin: EdgeInsets.all(20),
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(
                          strokeWidth: 3,
                        ),
                        SizedBox(height: 20),
                        Obx(() => Text(
                          compressionStatus.value,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        )),
                        SizedBox(height: 12),
                        Obx(() => isCompressingVideo.value
                            ? LinearProgressIndicator(
                          value: videoCompressProgress.value,
                          minHeight: 6,
                        )
                            : SizedBox.shrink()
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          barrierDismissible: false,
        );

        String? compressedPath;
        try {
          compressedPath = await compressVideo(video.path);
        } catch (e) {
          log("❌ Compression failed: $e");
          compressedPath = null;
        }

        final videoPath = compressedPath ?? video.path;

        final thumbnail = await generateVideoThumbnail(videoPath);
        final duration = await getVideoDuration(videoPath);

        if (Get.isDialogOpen ?? false) Get.back();

        uploadedVideos.add(XFile(videoPath));

        if (thumbnail != null) {
          videoThumbnailCache[videoPath] = thumbnail;
        }
        if (duration != null) {
          videoDurationCache[videoPath] = duration;
        }

        sendButton.value = true;
        fileTypeInput.value = false;
        update();

        log("✅ Video added");
      }
    } catch (e) {
      if (Get.isDialogOpen ?? false) Get.back();
      log("❌ Video picker error: $e");
      Get.snackbar('Error', 'Failed to process video');
    }
  }

  @override
  void onClose() {
    disposeAudioControllers();
    disposeVideoResources();
    disposeSocketResources();

    scrollController.dispose();
    messageController.dispose();
    editMessageController.dispose();
    replyMessageController.dispose();
    typingTimer?.cancel();

    messageFocusNode.dispose();
    editMessageFocusNode.dispose();

    super.onClose();
  }

  sendMessageDataAPI({
    required BuildContext context,
    required String conversationId,
    required String messageType,
    String? messageId,
    String? messageText,
    List<String>? filePaths,
    String? replyToId,
  }) async
  {
    try {
      sendMessagesLoader.value = true;
      update();

      final formData = FormData({"conversation_id": conversationId, "message_type": messageType});

      if (messageText != null && messageText.isNotEmpty) {
        formData.fields.add(MapEntry("message_text", messageText));
      }

      if (messageId != null) {
        formData.fields.add(MapEntry("edited_message_id", messageId));
      }
      if (replyToId != null) {
        formData.fields.add(MapEntry("reply_message_id", replyToId));
      }

      if (filePaths != null && filePaths.isNotEmpty) {
        for (final path in filePaths) {
          final file = File(path);
          if (await file.exists()) {
            formData.files.add(MapEntry("files", MultipartFile(path, filename: path.split('/').last)));
          }
        }
      }

      if (context.mounted) {
        getSendMessageResponseModel = await authenticationAPIRepository.postMessageRepo(context: context, messageSendModel: formData);

        sendMessagesLoader.value = false;
        update();


        if (getSendMessageResponseModel != null) {
          afterAPIGetSendMessageResponseModel.value = getSendMessageResponseModel!;
          if (getSendMessageResponseModel!.messageId != null) {
            processedMessageIds.add(getSendMessageResponseModel!.messageId!);
          }
          if (context.mounted) {
            await getMessagesListDataAPI(context: context, conversationId: conversationId);
          }
        }
      }
    } catch (e, stackTrace) {
      log("❌ sendMessageDataAPI error: $e");
      log("Stack: $stackTrace");
      sendMessagesLoader.value = false;
      update();
    }
  }

  callBlockUserAPI({required BuildContext context, required Map<String, dynamic> blockUserRequestModel}) async {
    blockUserLoader.value = true;
    update();

    blockUserResponseModel = await authenticationAPIRepository.blockUserCallRepo(
        context: context,
        blockUserRequestModel: blockUserRequestModel
    );

    if (blockUserResponseModel != null) {
      log("✅ Block API success: ${blockUserRequestModel.toString()}");
      afterAPIBlockUserResponseModel.value = blockUserResponseModel!;


      block.value = true;
      chatHomeController?.markActionPerformed(ChatActionType.block);
      if (getConversationsDetailDataResponseModel != null) {
        getConversationsDetailDataResponseModel!.isBlocked = true;
        getConversationsDetailDataResponseModel!.blockedByMe = true;
      }
      if (item != null) {
        item!.isBlocked = true;
        item!.blockedByMe = true;
      }

      blockUserLoader.value = false;
      update();
    } else {
      blockUserLoader.value = false;
      update();
    }
  }
  deleteMassageAPI({required BuildContext context, required Map<String, dynamic> blockUserRequestModel, required String messageId}) async {
    deleteMassageLoader.value = true;
    update();

    deleteMassageResponseModel = await authenticationAPIRepository.deleteMessageCallRepo(
      context: context,
      deleteMessageRequestModel: blockUserRequestModel,
      messageId: messageId,
    );

    if (deleteMassageResponseModel != null) {
      log("✅ Delete API successful: ${deleteMassageResponseModel.toString()}");


      chatMessages.removeWhere((m) => m.id == messageId);
      chatMessages.refresh();


      getMessagesListDataResponseModel?.messages?.removeWhere((m) => m.messageId == messageId);

      processedMessageIds.remove(messageId);
      removeFromProcessedCache(messageId);

      log("✅ Removed $messageId from ALL lists:");
      log("   - chatMessages (UI list)");
      log("   - getMessagesListDataResponseModel.messages (API list)");
      log("   - processedMessageIds cache");

      update();



      afterAPIDeleteMassageResponseModel.value = deleteMassageResponseModel!;

    }

    deleteMassageLoader.value = false;
    update();
  }

  getConversationsDetailDataAPI({required BuildContext context, required String conversationId}) async {
    conversationsDetailLoader.value = true;
    update();

    getConversationsDetailDataResponseModel = await authenticationAPIRepository.getConversationsDetailDataRepo(
      context: context,
      conversationId: conversationId,
    );

    if (getConversationsDetailDataResponseModel != null) {
      afterAPIGetConversationsDetailDataResponseModel.value = getConversationsDetailDataResponseModel!;
      conversationsDetailLoader.value = false;
      block.value = getConversationsDetailDataResponseModel!.isBlocked!;

      update();
    }
  }



  AgoraTokenResponseModel? agoraTokenPostResponseModel;
  Rx<AgoraTokenResponseModel> afterAPIAgoraTokenPostResponseModel = AgoraTokenResponseModel().obs;

  RxBool agoraTokenPostLoader = false.obs;

  agoraTokenPostAPI({required BuildContext context, required String callType}) async {
    agoraTokenPostLoader.value = true;
    update();

    agoraTokenPostResponseModel = await authenticationAPIRepository.agoraTokenPostDataRepo(
      context: context,
      agoraTokenPostDataRepoRequestModel: {
        "call_type": callType,
        "conversation_id": getConversationsDetailDataResponseModel!.conversationId,
        "expiration_time_seconds": 3600,
        "matched_user_id": getConversationsDetailDataResponseModel!.otherUserId
      },
    );

    if (agoraTokenPostResponseModel == null) {
      log("❌ Agora Token API returned null");
      agoraTokenPostLoader.value = false;
      update();
      return;
    }

    afterAPIAgoraTokenPostResponseModel.value = agoraTokenPostResponseModel!;
    log("✅ Agora Token API Success");



    agoraTokenPostLoader.value = false;
    update();
  }


  SendNotificationResponseModel? sendCallNotificationResponseModel;
  Rx<SendNotificationResponseModel> afterAPISendCallNotificationResponseModel = SendNotificationResponseModel().obs;

  RxBool sendCallNotificationLoader = false.obs;

  Future<void> getMessagesListDataAPI({required BuildContext context, required String conversationId}) async {
    getMessagesListLoader.value = true;

    beforeMessageId.value = '';
    hasMoreMessages.value = true;

    update();

    getMessagesListDataResponseModel = await authenticationAPIRepository.getMessagesListDataRepo(
      context: context,
      conversationId: conversationId,
      limit: 20,
    );

    if (getMessagesListDataResponseModel != null) {
      afterAPIGetMessagesListDataResponseModel.value = getMessagesListDataResponseModel!;
      if (getMessagesListDataResponseModel!.messages != null) {
        for (var msg in getMessagesListDataResponseModel!.messages!) {
          if (msg.messageId != null) {
            addToProcessedCache(msg.messageId!);
            processedMessageIds.add(msg.messageId!);
          }
        }
      }

      loadMessagesFromAPI();

      hasMoreMessages.value = getMessagesListDataResponseModel!.hasMore ?? false;

      log("✅ Messages loaded: ${chatMessages.length}");

      getMessagesListLoader.value = false;
      update();
    }
  }

  muteConversationAPI({required BuildContext context, required String conversationId, required String duration}) async {
    muteConversationLoader.value = true;
    update();

    muteConversationResponseModel = await authenticationAPIRepository.muteConversationCallRepo(
      context: context,
      conversationId: conversationId,
      muteConversationCallRequestModel: {"duration": duration},
    );

    if (muteConversationResponseModel != null) {
      afterAPIMuteConversationResponseModel.value = muteConversationResponseModel!;
      log("Muted conversation: ${jsonEncode(afterAPIMuteConversationResponseModel)}");
      muteConversationLoader.value = false;
      chatHomeController?.markActionPerformed(ChatActionType.mute);
      update();
    } else {
      muteConversationLoader.value = false;
      update();
    }
  }

  unBlockUserAPI({required BuildContext context, required String userId}) async {
    unBlockUserLoader.value = true;
    update();

    unBlockUserResponseModel = await authenticationAPIRepository.unBlockUserCallRepo(context: context, userId: userId);

    if (unBlockUserResponseModel != null) {
      afterAPIUnBlockUserResponseModel.value = unBlockUserResponseModel!;
      log("Unblocked user: ${jsonEncode(afterAPIUnBlockUserResponseModel)}");

      block.value = false;
      chatHomeController?.markActionPerformed(ChatActionType.unblock);
      if (getConversationsDetailDataResponseModel != null) {
        getConversationsDetailDataResponseModel!.isBlocked = false;
        getConversationsDetailDataResponseModel!.blockedByMe = false;
      }
      if (item != null) {
        item!.isBlocked = false;
        item!.blockedByMe = false;
      }
      unBlockUserLoader.value = false;
      update();
    } else {
      unBlockUserLoader.value = false;
      update();
    }
  }

  unMuteConversationAPI({required BuildContext context, required String conversationId}) async {
    unMuteConversationLoader.value = true;
    update();

    unMuteConversationResponseModel = await authenticationAPIRepository.unMuteConversationCallRepo(context: context, conversationId: conversationId);

    if (unMuteConversationResponseModel != null) {
      afterAPIUnMuteConversationResponseModel.value = unMuteConversationResponseModel!;
      log("Unmuted conversation: ${jsonEncode(afterAPIUnMuteConversationResponseModel)}");
      unMuteConversationLoader.value = false;
      chatHomeController?.markActionPerformed(ChatActionType.unmute);
      update();
    } else {
      unMuteConversationLoader.value = false;
      update();
    }
  }

  clearConversationAPI({required BuildContext context, required String conversationId}) async {
    clearConversationLoader.value = true;
    update();

    clearConversationResponseModel = await authenticationAPIRepository.clearConversationCallRepo(context: context, conversationId: conversationId);

    if (clearConversationResponseModel != null) {
      afterAPIClearConversationResponseModel.value = clearConversationResponseModel!;
      log("Cleared conversation: ${jsonEncode(afterAPIClearConversationResponseModel)}");
      clearConversationLoader.value = false;
      chatMessages.clear();
      chatHomeController?.markActionPerformed(ChatActionType.clearChat);
      update();
    } else {
      clearConversationLoader.value = false;
      update();
    }
  }
  void showPermissionDialog({
    required BuildContext context,
    required String title,
    required String message,
    required VoidCallback onOpenSettings,
  })
  {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: customColors.brandColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: customColors.customTextFieldBorderColor ?? Colors.grey,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: customColors.customTextFieldBorderColor?.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.lock_outline,
                  size: 32,
                  color: customColors.onBoardTitleColor,
                ),
              ),

              SizedBox(height: 16),


              Text(
                title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: customColors.onBoardTitleColor,
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 12),


              Text(
                message,
                style: TextStyle(
                  fontSize: 14,
                  color: customColors.onBoardDescColor,
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 24),


              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      child: Text('Cancel'),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onOpenSettings,
                      child: Text('Open Settings'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> clearAudioInputs() async {
    if (recordedFilePath.value.isNotEmpty) {
      for (var segment in recordedSegments) {
        await deleteFileIfExists(segment);
      }
      recordedSegments.clear();

      recordedFilePath.value = '';
      recordingSeconds.value = 0;
      playbackPositionSeconds.value = 0;
      playbackTotalSeconds.value = 0;
    }

    audioView.value = false;
    audioRecording.value = false;
    audioRecordingPlay.value = false;
  }


  Future<void> clearInputs() async {
    messageController.clear();
    editMessageController.clear();
    replyMessageController.clear();

    uploadedPhotos.clear();
    uploadedVideos.clear();
    uploadedFiles.clear();

    sendButton.value = false;
    fileTypeInput.value = false;
  }

  List<String> muteNotificationTimeList = [
    AppConstants.muteNotificationTime1.tr,
    AppConstants.muteNotificationTime2.tr,
    AppConstants.muteNotificationTime3.tr,
  ];
  RxList<String> muteNotificationTimeSelected = <String>[].obs;

  void updateMuteNotificationTime(String value, BuildContext context) {
    muteNotificationTimeSelected.assignAll([value]);
    update();

    final model = getConversationsDetailDataResponseModel;
    if (model == null) return;

    if (value == AppConstants.notificationsOption1.tr && model.isMuted == true) {
      model.isMuted = false;
      update();

      unMuteConversationAPI(context: context, conversationId: _conversationId);
    } else if (value == AppConstants.muteNotificationTime1.tr) {
      model.isMuted = true;
      update();

      muteConversationAPI(context: context, conversationId: _conversationId, duration: "8_hours");
    } else if (value == AppConstants.muteNotificationTime2.tr) {
      model.isMuted = true;
      update();

      muteConversationAPI(context: context, conversationId: _conversationId, duration: "1_week");
    } else if (value == AppConstants.muteNotificationTime3.tr) {
      model.isMuted = true;
      update();

      muteConversationAPI(context: context, conversationId: _conversationId, duration: "always");
    }
  }
}




