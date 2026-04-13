import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';

import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/conversations_list_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/start_conversation_response_model.dart'
    as start;

import 'package:neho_app/infrastructure/models/responses/common_message_model.dart'
    as common;

class ChatDetailsScreenController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  ChatDetailsScreenController({required this.authenticationAPIRepository});

  RxBool block = false.obs;
  String userId = "";
  String userUserName = "";
  String userPhotoUrl = "";
  String userOpeningQes = "";
  RxBool replyEnable = false.obs;
  RxBool startConversationLoader = false.obs;



  List<String> muteNotificationTimeList = [
    AppConstants.muteNotificationTime1.tr,
    AppConstants.muteNotificationTime2.tr,
    AppConstants.muteNotificationTime3.tr,
  ];
  Conversation? object1;
  RxList<String> muteNotificationTimeSelected = <String>[].obs;
  start.StartConversationResponseModel? startConversationResponseModel;
  Rx<start.StartConversationResponseModel>
  afterAPICallStartConversationResponseModel =
      start.StartConversationResponseModel().obs;

  final Rx<TextEditingController> firstAnsController =
      TextEditingController().obs;
  final Rx<FocusNode> firstAnsFocusNode = FocusNode().obs;



  @override
  void onInit() {
    if (Get.arguments != null) {
      userId = Get.arguments["userId"];
      userUserName = Get.arguments["userUserName"];
      userPhotoUrl = Get.arguments["userPhotoUrl"];
      userOpeningQes = Get.arguments["userOpeningQes"];
    }
    super.onInit();
  }









  callStartConversationAPI({required BuildContext context}) async {
    startConversationLoader.value = true;
    update();

    final response = await authenticationAPIRepository
        .startConversationDataRepo(
          context: context,
          postStartConversationRequestModel: {
            "initial_message": firstAnsController.value.text,
            "recipient_user_id": userId,
          },
        );

    if (response == null) {
      startConversationLoader.value = false;
      update();
      return;
    }

    startConversationResponseModel = response;

    final conversation = mapStartConversationToConversation(response);

    startConversationLoader.value = false;
    update();

    Get.offAllNamed(
      RoutesConstants.chatScreen,
      arguments: {
        "conversationId": response.conversationId,
        "object": conversation,
      },
    );
  }

  List<common.Message>? mapStartMessagesToCommon(
    List<start.Message>? messages,
  )
  {
    if (messages == null || messages.isEmpty) return [];

    return messages.map((msg) {
      return common.Message(
        messageId: msg.messageId,
        conversationId: msg.conversationId,
        senderId: msg.senderId,
        senderName: msg.senderName,
        senderPhotoUrl: msg.senderPhotoUrl,
        messageType: msg.messageType,
        messageText: msg.messageText,
        attachments: msg.attachments,

        isDeleted: msg.isDeleted,
        isEdited: msg.isEdited,
        createdAt: msg.createdAt,
        updatedAt: msg.updatedAt,
      );
    }).toList();
  }

  MessageType? parseMessageType(String? value) {
    if (value == null) return null;
    return MessageType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => MessageType.text,
    );
  }

  void updateMuteNotificationTime(String value) {
    muteNotificationTimeSelected.assignAll([value]);
    update();
  }

  Conversation mapStartConversationToConversation(
    start.StartConversationResponseModel data,
  ) {
    return Conversation(
      id: data.id,
      conversationId: data.conversationId,
      userId: data.userId,
      otherUserId: data.otherUserId,
      otherUserName: data.otherUserName,
      otherUserUsername: data.otherUserUsername,
      otherUserPhotoUrl: data.otherUserPhotoUrl,
      otherUserIsOnline: data.otherUserIsOnline,
      otherUserLastSeen: data.otherUserLastSeen,
      lastMessageText: data.lastMessageText,
      lastMessageType: parseMessageType(data.lastMessageType),

      lastMessageSenderId: data.lastMessageSenderId,
      lastMessageAt: data.lastMessageAt!,

      messages: mapStartMessagesToCommon(data.messages),
      unreadCount: data.unreadCount,
      isMuted: data.isMuted,
      mutedUntil: data.mutedUntil,
      isBlocked: data.isBlocked,
      isUnmatched: data.isUnmatched,
      isFavorite: data.isFavorite,
      isPinned: data.isPinned,
      lastReadMessageId: data.lastReadMessageId,
      lastReadAt: data.lastReadAt,
      clearedAt: data.clearedAt,
      createdAt: data.createdAt,
      updatedAt: data.updatedAt,
    );
  }


}
