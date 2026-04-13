
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';

import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:neho_app/Infrastructure/Commons/Constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';

import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_text_form_field.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/screens/chat_flow_screens/chat_home_screen_controller.dart';
import 'package:neho_app/UI/screens/profile_inner_flow_screens_dir/profile_inner_common_widgets.dart';
import 'package:neho_app/UI/screens/voice_call_flow/call_controller.dart';

import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/shared/network/no_internet_view.dart';

import 'chat_screen_widgets.dart';
import 'chat_screen_controller.dart';
import 'full_screen_video_player_screen.dart';


class ChatScreen extends GetView<ChatScreenController> {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChatScreenController>(
      init: Get.find<ChatScreenController>(),
      builder: (ChatScreenController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;

        return NoInternet(
          widget: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: Scaffold(
              resizeToAvoidBottomInset: true,
              body: Container(
                height: double.infinity,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      (Theme.of(context).brightness ==
                              Brightness.light
                          ? ImageConstants.noiseBgLight
                          : ImageConstants.noiseBgDark),
                    ),
                    fit: BoxFit.cover,
                  ),
                ),

                child: Column(
                  children: [
                    Container(height: MediaQuery.of(context).padding.top),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 72,
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          NehoCustomGlassEffectButton(
                            onTap: () {
                              if (controller.byChatHome.value) {
                                Get.back();
                              } else {
                                Get.offAllNamed(
                                  RoutesConstants.homeNavigationScreen,
                                  arguments: {"index": 3},
                                );
                              }
                            },
                            imagePath: ImageConstants.backIcon,
                          ),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CustomInkWell(
                                  onTap: () {
                                    Get.toNamed(
                                      RoutesConstants.chatProfileScreen,
                                      arguments: {
                                        "conversationId": controller
                                            .getConversationsDetailDataResponseModel
                                            ?.conversationId,
                                      },
                                    );
                                  },
                                  child: Container(
                                    width: 40,
                                    clipBehavior: Clip.hardEdge,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: controller.item != null
                                        ? Image.network(
                                            controller.item!.otherUserPhotoUrl!,
                                            fit: BoxFit.cover,
                                            errorBuilder: (_, __, ___) =>
                                                Icon(Icons.person, size: 40),
                                          )
                                        : Icon(Icons.person, size: 40),
                                  ).paddingSymmetric(horizontal: 8),
                                ),
                                Expanded(
                                  child: CustomInkWell(
                                    onTap: () {
                                      Get.toNamed(
                                        RoutesConstants.chatProfileScreen,
                                        arguments: {
                                          "conversationId":
                                              controller.item!.conversationId,
                                        },
                                      );
                                    },

                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CustomBaseTextWidget(
                                          title:
                                              "${controller.item?.otherUserName}",
                                          fontSize: 16,
                                          textOverflow: TextOverflow.ellipsis,
                                          maxLine: 1,
                                          fontFamily:
                                              FontConstant.archivoMedium,
                                          titleColor:
                                              customColors.onBoardTitleColor,
                                        ),
                                        CustomBaseTextWidget(
                                          title:
                                              controller.isOtherUserTyping.value
                                              ? "typing..."
                                              : controller
                                                        .item
                                                        ?.otherUserIsOnline ==
                                                    true
                                              ? AppConstants.online.tr
                                              : controller
                                                        .getConversationsDetailDataResponseModel
                                                        ?.lastMessageAt !=
                                                    null
                                              ? ChatTimeFormatter.format(
                                                  controller
                                                      .getConversationsDetailDataResponseModel
                                                      ?.lastMessageAt!
                                                      .toString(),
                                                )
                                              : controller
                                                        .item
                                                        ?.lastMessageAt !=
                                                    null
                                              ? ChatTimeFormatter.format(
                                                  controller
                                                      .item!
                                                      .lastMessageAt!
                                                      .toString(),
                                                )
                                              : "",
                                          fontSize: 10,
                                          textOverflow: TextOverflow.ellipsis,
                                          fontFamily:
                                              FontConstant.archivoRegular,
                                          titleColor:
                                              customColors.onBoardDescColor,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(width: 8),

                              Obx(() {
                                return NehoCustomGlassEffectButton(
                                  onTap: () async {
                                          log("==== Start a call for any user ====");
                                          final callController =
                                              Get.find<CallController>();
                                          await callController.startAudioCall(
                                            userId:
                                                controller.item!.otherUserId!,
                                            userName:
                                                controller.item!.otherUserName!,
                                            userImage: controller
                                                .item!
                                                .otherUserPhotoUrl!,
                                            conversationId: controller.item!.conversationId!,
                                            context: context
                                          );
                                        },
                                  imagePath: ImageConstants.chatCallIcon,
                                );
                              }),

                              SizedBox(width: 8),
                              Obx(() {
                                return NehoCustomGlassEffectButton(
                                  onTap:  () async {
                                          final callController =
                                              Get.find<CallController>();
                                          await callController.startVideoCall(
                                            userId:
                                                controller.item!.otherUserId!,
                                            userName:
                                                controller.item!.otherUserName!,
                                            userImage: controller
                                                .item!
                                                .otherUserPhotoUrl!,
                                            conversationId: controller.item!.conversationId!,
                                            context: context
                                          );
                                        },
                                  imagePath: ImageConstants.chatVideoCallIcon,
                                );
                              }),

                              SizedBox(width: 8),
                              NehoCustomGlassEffectButton(
                                onTap: () {
                                  ChatScreenBottomSheet.showMoreGlassBottomSheet(
                                    context: context,
                                    height: 360,
                                    closeHide: true,
                                    child: Column(
                                      children: [
                                        NehoCustomButton(
                                          buttonText:
                                              controller
                                                      .getConversationsDetailDataResponseModel
                                                      ?.isMuted ==
                                                  true
                                              ? AppConstants.unmute.tr
                                              : AppConstants.mute.tr,
                                          secondary: true,
                                          onCustomButtonTap: () {
                                            Get.back();
                                            if (controller
                                                    .getConversationsDetailDataResponseModel
                                                    ?.isMuted ==
                                                true) {
                                              controller
                                                      .getConversationsDetailDataResponseModel
                                                      ?.isMuted =
                                                  false;
                                              controller.update();
                                              controller.unMuteConversationAPI(
                                                context: context,
                                                conversationId:
                                                    controller.conversationId,
                                              );
                                            } else {
                                              ChatScreenBottomSheet.showMoreGlassBottomSheet(
                                                context: context,
                                                height: 370,
                                                title: AppConstants.mute.tr,
                                                subtitle:
                                                    AppConstants.muteDes.tr,
                                                child: Column(
                                                  children: [
                                                    Obx(() {
                                                      return NehoSelectableList(
                                                        options: controller
                                                            .muteNotificationTimeList,
                                                        selectedList: controller
                                                            .muteNotificationTimeSelected
                                                            .toList(),
                                                        onSelect: (value) {
                                                          controller
                                                              .updateMuteNotificationTime(
                                                                value,
                                                                context,
                                                              );
                                                        },
                                                      );
                                                    }).paddingSymmetric(
                                                      vertical: 16,
                                                    ),
                                                    NehoCustomButton(
                                                      buttonText:
                                                          AppConstants.mute.tr,
                                                      isPrimary: true,
                                                      onCustomButtonTap: () {
                                                        controller
                                                            .muteNotificationTimeSelected
                                                            .assignAll([]);

                                                        controller.update();
                                                        Get.back();
                                                      },
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }
                                          },
                                        ),
                                        SizedBox(height: 12),
                                        NehoCustomButton(
                                          buttonText: AppConstants.clearChat.tr,
                                          secondary: true,
                                          onCustomButtonTap: () {
                                            Get.back();
                                            ChatScreenBottomSheet.showMoreGlassBottomSheet(
                                              context: context,
                                              height: 270,
                                              closeHide: true,

                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  SizedBox(height: 16),
                                                  CustomBaseTextWidget(
                                                    title: AppConstants
                                                        .clearChatQes
                                                        .tr,
                                                    titleColor: customColors
                                                        .onBoardTitleColor,
                                                    fontSize: 20,
                                                    titleTextAlign:
                                                        TextAlign.center,
                                                    fontFamily: FontConstant
                                                        .archivoMedium,
                                                  ),
                                                  SizedBox(height: 10),
                                                  CustomBaseTextWidget(
                                                    title: AppConstants
                                                        .clearChatAns
                                                        .tr,
                                                    titleColor: customColors
                                                        .onBoardTitleColor,
                                                    fontSize: 14,
                                                    titleTextAlign:
                                                        TextAlign.center,
                                                    fontFamily: FontConstant
                                                        .archivoRegular,
                                                  ),
                                                  SizedBox(height: 24),
                                                  NehoCustomButton(
                                                    buttonText: AppConstants
                                                        .clearChat
                                                        .tr,
                                                    isPrimary: true,
                                                    onCustomButtonTap: () {
                                                      controller
                                                          .clearConversationAPI(
                                                            context: context,
                                                            conversationId:
                                                                controller
                                                                    .conversationId,
                                                          );

                                                      controller.update();
                                                      Get.back();
                                                    },
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                        SizedBox(height: 12),
                                        NehoCustomButton(
                                          buttonText: controller.block.value?AppConstants.blocked.tr:AppConstants.block.tr,
                                          secondary: true,
                                          onCustomButtonTap: controller.block.value?(){}:() {
                                            Get.back();
                                            ChatScreenBottomSheet.blockSheet(
                                              context,
                                            );
                                          },
                                          titleColor: customColors.redColor,
                                        ),
                                        SizedBox(height: 28),
                                        NehoCustomButton(
                                          buttonText: AppConstants.cancel.tr,
                                          isPrimary: true,
                                          onCustomButtonTap: () {
                                            Get.back();
                                          },
                                        ),
                                      ],
                                    ),
                                  );
                                },
                                imagePath: ImageConstants.chatMoreIcon,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Positioned.fill(
                            child: Obx(() {
                              return ListView.builder(
                                controller: controller.scrollController,
                                reverse: true,
                                physics: BouncingScrollPhysics(),
                                padding: EdgeInsets.only(
                                  left: 16,
                                  right: 16,
                                  top: 8,
                                  bottom: controller.block.value == true
                                      ? 70
                                      : 8,
                                ),
                                itemCount:
                                    controller.chatMessages.length +
                                    (controller.isLoadingMoreMessages.value
                                        ? 1
                                        : 0),
                                itemBuilder: (context, index) {
                                  final messageKey = GlobalKey();
                                  if (index == controller.chatMessages.length) {
                                    return controller
                                            .isLoadingMoreMessages
                                            .value
                                        ? Padding(
                                            padding: EdgeInsets.all(12.0),
                                            child: Center(
                                              child: Column(
                                                children: [
                                                  CircularProgressIndicator(
                                                    valueColor:
                                                        AlwaysStoppedAnimation<
                                                          Color
                                                        >(
                                                          customColors
                                                                  .onBoardTitleColor ??
                                                              Colors.purple,
                                                        ),
                                                  ),
                                                  SizedBox(height: 8),
                                                  CustomBaseTextWidget(
                                                    title:
                                                        "Loading older messages...",
                                                    fontSize: 12,
                                                    fontFamily: FontConstant
                                                        .archivoRegular,
                                                    titleColor: customColors
                                                        .onBoardDescColor,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          )
                                        : const SizedBox();
                                  }

                                  final chatMessage =
                                      controller.chatMessages[index];

                                  bool showDateSeparator = false;
                                  if (index ==
                                      controller.chatMessages.length - 1) {
                                    showDateSeparator = true;
                                  } else {
                                    final currentDate = DateTime(
                                      chatMessage.timestamp.year,
                                      chatMessage.timestamp.month,
                                      chatMessage.timestamp.day,
                                    );
                                    final nextMessage =
                                        controller.chatMessages[index + 1];
                                    final nextDate = DateTime(
                                      nextMessage.timestamp.year,
                                      nextMessage.timestamp.month,
                                      nextMessage.timestamp.day,
                                    );
                                    showDateSeparator = !currentDate
                                        .isAtSameMomentAs(nextDate);
                                  }

                                  if (index == 0) {
                                    return Column(
                                      children: [
                                        if (showDateSeparator)
                                          Center(
                                            child: CustomBaseTextWidget(
                                              title: formatDateSeparator(
                                                chatMessage.timestamp,
                                              ),
                                              fontSize: 12,
                                              fontFamily:
                                                  FontConstant.archivoRegular,
                                              titleColor:
                                                  customColors.onBoardDescColor,
                                            ),
                                          ),

                                        GestureDetector(
                                          onTap: () {
                                            if (chatMessage.type ==
                                                MessageType.video) {
                                              List<String> videoUrls =
                                                  chatMessage.attachments ??
                                                  (chatMessage.filePath != null
                                                      ? [chatMessage.filePath!]
                                                      : []);

                                              if (videoUrls.isNotEmpty) {
                                                Get.to(
                                                  () =>
                                                      FullScreenVideoPlayerScreen(),
                                                  arguments: videoUrls,
                                                  transition: Transition.fadeIn,
                                                );
                                              }
                                            } else if (chatMessage.type ==
                                                MessageType.image) {
                                              controller.messageFocusNode
                                                  .unfocus();
                                              showMessageActionsPopup(
                                                context: context,
                                                messageKey: messageKey,
                                                messageWidget:
                                                    buildChatMessageBubble(
                                                      chatMessage,
                                                      context,
                                                    ),
                                                isSender: chatMessage.isSender,
                                                allVideos: [],
                                                message: chatMessage.text,
                                                showImage: true,
                                                messageId: chatMessage.id,
                                                allImages:
                                                    chatMessage.attachments,
                                              );
                                            }
                                          },
                                          onLongPress: () {
                                            controller.messageFocusNode
                                                .unfocus();
                                            showMessageActionsPopup(
                                              context: context,
                                              messageKey: messageKey,
                                              messageWidget:
                                                  buildChatMessageBubble(
                                                    chatMessage,
                                                    context,
                                                  ),
                                              isSender: chatMessage.isSender,
                                              allVideos:
                                                  chatMessage.type ==
                                                      MessageType.video
                                                  ? (chatMessage.attachments ??
                                                        [chatMessage.filePath!])
                                                  : [],
                                              message: chatMessage.text,
                                              showImage:
                                                  chatMessage.type ==
                                                  MessageType.image,
                                              messageId: chatMessage.id,
                                              allImages:
                                                  chatMessage.type ==
                                                      MessageType.image
                                                  ? chatMessage.attachments
                                                  : [],
                                            );
                                          },
                                          child: Container(
                                            key: messageKey,
                                            child: buildChatMessageBubble(
                                              chatMessage,
                                              context,
                                            ),
                                          ),
                                        ).paddingOnly(bottom: 100),
                                      ],
                                    );
                                  }

                                  return Column(
                                    children: [
                                      if (showDateSeparator)
                                        Center(
                                          child: CustomBaseTextWidget(
                                            title: formatDateSeparator(
                                              chatMessage.timestamp,
                                            ),
                                            fontSize: 12,
                                            fontFamily:
                                                FontConstant.archivoRegular,
                                            titleColor:
                                                customColors.onBoardDescColor,
                                          ),
                                        ),

                                      GestureDetector(
                                        onTap: () {
                                          if (chatMessage.type ==
                                              MessageType.video) {
                                            List<String> videoUrls =
                                                chatMessage.attachments ??
                                                (chatMessage.filePath != null
                                                    ? [chatMessage.filePath!]
                                                    : []);

                                            if (videoUrls.isNotEmpty) {
                                              Get.to(
                                                () =>
                                                    FullScreenVideoPlayerScreen(),
                                                arguments: videoUrls,
                                                transition: Transition.fadeIn,
                                              );
                                            }
                                          } else if (chatMessage.type ==
                                              MessageType.image) {
                                            controller.messageFocusNode
                                                .unfocus();
                                            showMessageActionsPopup(
                                              context: context,
                                              messageKey: messageKey,
                                              messageWidget:
                                                  buildChatMessageBubble(
                                                    chatMessage,
                                                    context,
                                                  ),
                                              isSender: chatMessage.isSender,
                                              allVideos: [],
                                              message: chatMessage.text,
                                              showImage: true,
                                              messageId: chatMessage.id,
                                              allImages:
                                                  chatMessage.attachments,
                                            );
                                          }
                                        },
                                        onLongPress: () {
                                          controller.messageFocusNode.unfocus();
                                          showMessageActionsPopup(
                                            context: context,
                                            messageKey: messageKey,
                                            showImage:
                                                chatMessage.type ==
                                                MessageType.image,
                                            messageWidget:
                                                buildChatMessageBubble(
                                                  chatMessage,
                                                  context,
                                                ),
                                            isSender: chatMessage.isSender,
                                            message: chatMessage.text,
                                            allVideos:
                                                chatMessage.type ==
                                                    MessageType.video
                                                ? (chatMessage.attachments ??
                                                      [chatMessage.filePath!])
                                                : [],
                                            messageId: chatMessage.id,
                                            allImages:
                                                chatMessage.type ==
                                                    MessageType.image
                                                ? chatMessage.attachments
                                                : [],
                                          );
                                        },
                                        child: Container(
                                          key: messageKey,
                                          child: buildChatMessageBubble(
                                            chatMessage,
                                            context,
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              );
                            }),
                          ),

                          Obx(() {
                            return controller.block.value == true
                                ? Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          color: customColors.brandColor,
                                        ),
                                        child: Column(
                                          children: [
                                            Divider(height: 0),
                                            NehoCustomButton(
                                              isPrimary: true,
                                              onCustomButtonTap: () {
                                                controller.clearConversationAPI(
                                                  context: context,
                                                  conversationId:
                                                      controller.conversationId,
                                                );
                                                controller.update();
                                              },
                                              loading: controller
                                                  .clearConversationLoader
                                                  .value,
                                              color: customColors.redColor,titleColor: Colors.white,
                                              buttonText:
                                                  AppConstants.deleteChat.tr,
                                            ).paddingSymmetric(
                                              vertical: 8,
                                              horizontal: 16,
                                            ),
                                            NehoCustomButton(
                                              isPrimary: true,
                                              loading: controller
                                                  .unBlockUserLoader
                                                  .value,
                                              onCustomButtonTap: () {
                                                if (controller
                                                        .item
                                                        ?.blockedByMe ==
                                                    true) {
                                                  controller.unBlockUserAPI(
                                                    context: context,
                                                    userId: controller
                                                        .item!
                                                        .otherUserId!,
                                                  );
                                                } else {
                                                  Get.snackbar(
                                                    'Cannot Unblock',
                                                    'You were blocked by this user',
                                                    backgroundColor:
                                                        customColors.redColor,
                                                    colorText: Colors.white,
                                                  );
                                                }
                                              },
                                              buttonText:
                                                  controller
                                                          .item
                                                          ?.blockedByMe ==
                                                      true
                                                  ? AppConstants.unBlock.tr
                                                  : "You are blocked",
                                            ).paddingSymmetric(
                                              vertical: 8,
                                              horizontal: 16,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  )
                                : NehoCustomGlassContainer(
                                    width: double.infinity,

                                    child: controller.audioView.value == true
                                        ? Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Obx(() {
                                                String fmt(int seconds) {
                                                  final m = (seconds ~/ 60)
                                                      .toString()
                                                      .padLeft(2, '0');
                                                  final s = (seconds % 60)
                                                      .toString()
                                                      .padLeft(2, '0');
                                                  return '$m:$s';
                                                }

                                                int displaySeconds;

                                                if (controller
                                                    .audioRecording
                                                    .value) {
                                                  displaySeconds = controller
                                                      .recordingSeconds
                                                      .value;
                                                } else if (controller
                                                    .audioRecordingPlay
                                                    .value) {
                                                  displaySeconds =
                                                      (controller
                                                          .playbackTotalSeconds
                                                          .value) -
                                                      controller
                                                          .playbackPositionSeconds
                                                          .value;
                                                } else if (controller
                                                    .recordedFilePath
                                                    .value
                                                    .isNotEmpty) {
                                                  displaySeconds = controller
                                                      .playbackTotalSeconds
                                                      .value;
                                                } else {
                                                  displaySeconds = 0;
                                                }

                                                return Row(
                                                  children: [
                                                    Obx(() {
                                                      return GestureDetector(
                                                        onTap: () {
                                                          if (!controller
                                                                  .audioRecording
                                                                  .value &&
                                                              controller
                                                                  .recordedFilePath
                                                                  .value
                                                                  .isNotEmpty) {
                                                            controller
                                                                .togglePlayback();
                                                          }
                                                        },
                                                        child: Container(
                                                          width: 40,
                                                          height: 40,
                                                          decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  12,
                                                                ),
                                                            color: customColors
                                                                .brandColor,
                                                            border: Border.all(
                                                              color: customColors
                                                                  .customTextFieldBorderColor!,
                                                              width: 1.2,
                                                            ),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  8,
                                                                ),
                                                            child: SvgPicture.asset(
                                                              controller
                                                                      .audioRecordingPlay
                                                                      .value
                                                                  ? ImageConstants
                                                                        .chatPauseAudioIcon
                                                                  : ImageConstants
                                                                        .chatPlayAudioIcon,
                                                              colorFilter: ColorFilter.mode(
                                                                controller
                                                                        .recordedFilePath
                                                                        .value
                                                                        .isNotEmpty
                                                                    ? customColors
                                                                          .onBoardTitleColor!
                                                                    : customColors
                                                                          .onBoardDescColor!,
                                                                BlendMode.srcIn,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    }),

                                                    const SizedBox(width: 10),

                                                    Obx(() {
                                                      return Expanded(
                                                        child:
                                                            controller
                                                                .audioRecording
                                                                .value
                                                            ? RotatedBox(
                                                                quarterTurns: 2,
                                                                child: AudioWaveforms(
                                                                  recorderController:
                                                                      controller
                                                                          .recorderController,
                                                                  size: const Size(
                                                                    double
                                                                        .infinity,
                                                                    40,
                                                                  ),
                                                                  waveStyle: WaveStyle(
                                                                    showMiddleLine:
                                                                        false,
                                                                    extendWaveform:
                                                                        true,
                                                                    waveThickness:
                                                                        2,
                                                                    spacing: 6,
                                                                    scaleFactor:
                                                                        100,
                                                                    waveColor:
                                                                        customColors
                                                                            .onBoardTitleColor!,
                                                                  ),
                                                                ),
                                                              )
                                                            : RotatedBox(
                                                                quarterTurns: 2,
                                                                child: AudioFileWaveforms(
                                                                  playerController:
                                                                      controller
                                                                          .playerController,
                                                                  size: const Size(
                                                                    double
                                                                        .infinity,
                                                                    40,
                                                                  ),
                                                                  playerWaveStyle: PlayerWaveStyle(
                                                                    fixedWaveColor:
                                                                        customColors
                                                                            .onBoardTitleColor!,
                                                                    liveWaveColor:
                                                                        customColors
                                                                            .onBoardDescColor!,
                                                                    scaleFactor:
                                                                        100,
                                                                    spacing: 6,
                                                                    waveThickness:
                                                                        2,
                                                                    showSeekLine:
                                                                        true,
                                                                  ),
                                                                ),
                                                              ),
                                                      );
                                                    }),

                                                    const SizedBox(width: 10),

                                                    CustomBaseTextWidget(
                                                      title: fmt(
                                                        displaySeconds,
                                                      ),
                                                      fontSize: 16,
                                                      fontFamily: FontConstant
                                                          .archivoMedium,
                                                      titleColor: customColors
                                                          .onBoardDescColor,
                                                    ),
                                                  ],
                                                ).paddingSymmetric(
                                                  vertical: 12,
                                                );
                                              }),

                                              Obx(() {
                                                return Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    GestureDetector(
                                                      onTap: () async {
                                                        await controller
                                                            .deleteRecording();

                                                        controller
                                                                .sendButton
                                                                .value =
                                                            false;
                                                        controller
                                                                .audioView
                                                                .value =
                                                            false;
                                                        controller.update();
                                                      },
                                                      child: Container(
                                                        width: 56,
                                                        height: 56,
                                                        decoration: BoxDecoration(
                                                          color: customColors
                                                              .customTextFieldErrorFilledColor,
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                16,
                                                              ),
                                                        ),
                                                        child: SvgPicture.asset(
                                                          ImageConstants
                                                              .chatDeleteMessageIcon,
                                                          colorFilter:
                                                              ColorFilter.mode(
                                                                customColors
                                                                    .redColor!,
                                                                BlendMode.srcIn,
                                                              ),
                                                        ).paddingAll(18),
                                                      ),
                                                    ),

                                                    GestureDetector(
                                                      onTap: () => controller
                                                          .toggleRecording(),
                                                      child: Container(
                                                        width: 56,
                                                        height: 56,
                                                        decoration: BoxDecoration(
                                                          color: customColors
                                                              .customTextFieldBorderColor,
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                16,
                                                              ),
                                                        ),
                                                        child: SvgPicture.asset(
                                                          controller
                                                                  .audioRecording
                                                                  .value
                                                              ? ImageConstants
                                                                    .chatPauseAudioIcon
                                                              : ImageConstants
                                                                    .chatAudioIcon,
                                                          colorFilter:
                                                              ColorFilter.mode(
                                                                customColors
                                                                    .onBoardTitleColor!,
                                                                BlendMode.srcIn,
                                                              ),
                                                        ).paddingAll(18),
                                                      ),
                                                    ),

                                                    controller
                                                            .sendMessagesLoader
                                                            .value
                                                        ? Container(
                                                            width: 56,
                                                            height: 56,
                                                            decoration: BoxDecoration(
                                                              color:
                                                                  controller
                                                                          .recordedFilePath
                                                                          .value
                                                                          .isNotEmpty &&
                                                                      !controller
                                                                          .audioRecording
                                                                          .value
                                                                  ? customColors
                                                                        .onBoardTitleColor
                                                                  : customColors
                                                                        .customTextFieldBorderColor!
                                                                        .withValues(
                                                                          alpha:
                                                                              0.5,
                                                                        ),
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    16,
                                                                  ),
                                                            ),
                                                            child: SvgPicture.asset(
                                                              ImageConstants
                                                                  .chatSendIcon,
                                                              colorFilter: ColorFilter.mode(
                                                                controller
                                                                            .recordedFilePath
                                                                            .value
                                                                            .isNotEmpty &&
                                                                        !controller
                                                                            .audioRecording
                                                                            .value
                                                                    ? customColors
                                                                          .toggleColor!
                                                                    : customColors
                                                                          .onBoardDescColor!,
                                                                BlendMode.srcIn,
                                                              ),
                                                            ).paddingAll(18),
                                                          )
                                                        : GestureDetector(
                                                            onTap: () async {
                                                              if (controller
                                                                      .recordedFilePath
                                                                      .value
                                                                      .isNotEmpty &&
                                                                  !controller
                                                                      .audioRecording
                                                                      .value) {
                                                                await controller
                                                                    .sendMessage();
                                                              }
                                                            },
                                                            child: Container(
                                                              width: 56,
                                                              height: 56,
                                                              decoration: BoxDecoration(
                                                                color:
                                                                    controller
                                                                            .recordedFilePath
                                                                            .value
                                                                            .isNotEmpty &&
                                                                        !controller
                                                                            .audioRecording
                                                                            .value
                                                                    ? customColors
                                                                          .onBoardTitleColor
                                                                    : customColors
                                                                          .customTextFieldBorderColor!
                                                                          .withValues(
                                                                            alpha:
                                                                                0.5,
                                                                          ),
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                      16,
                                                                    ),
                                                              ),
                                                              child: SvgPicture.asset(
                                                                ImageConstants
                                                                    .chatSendIcon,
                                                                colorFilter: ColorFilter.mode(
                                                                  controller
                                                                              .recordedFilePath
                                                                              .value
                                                                              .isNotEmpty &&
                                                                          !controller
                                                                              .audioRecording
                                                                              .value
                                                                      ? customColors
                                                                            .toggleColor!
                                                                      : customColors
                                                                            .onBoardDescColor!,
                                                                  BlendMode
                                                                      .srcIn,
                                                                ),
                                                              ).paddingAll(18),
                                                            ),
                                                          ),
                                                  ],
                                                );
                                              }),
                                            ],
                                          )
                                        : Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Obx(() {
                                                final photos =
                                                    controller.uploadedPhotos;
                                                final videos =
                                                    controller.uploadedVideos;
                                                final files =
                                                    controller.uploadedFiles;

                                                final attachments =
                                                    <Map<String, dynamic>>[];
                                                for (
                                                  var i = 0;
                                                  i < photos.length;
                                                  i++
                                                ) {
                                                  attachments.add({
                                                    'type': 'photo',
                                                    'index': i,
                                                    'path': photos[i].path,
                                                  });
                                                }
                                                for (
                                                  var i = 0;
                                                  i < videos.length;
                                                  i++
                                                ) {
                                                  attachments.add({
                                                    'type': 'video',
                                                    'index': i,
                                                    'path': videos[i].path,
                                                  });
                                                }
                                                for (
                                                  var i = 0;
                                                  i < files.length;
                                                  i++
                                                ) {
                                                  attachments.add({
                                                    'type': 'file',
                                                    'index': i,
                                                    'name': files[i].name,
                                                    'path': files[i].path,
                                                  });
                                                }
                                                return Visibility(
                                                  visible:
                                                      attachments.isNotEmpty,
                                                  child: SingleChildScrollView(
                                                    scrollDirection:
                                                        Axis.horizontal,
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      children: List.generate(attachments.length, (
                                                        i,
                                                      ) {
                                                        final att =
                                                            attachments[i];

                                                        Widget thumb;
                                                        if (att['type'] ==
                                                            'photo') {
                                                          thumb = Image.file(
                                                            File(att['path']),
                                                            fit: BoxFit.cover,
                                                          );
                                                        } else if (att['type'] ==
                                                            'video') {
                                                          final thumbnailPath =
                                                              controller
                                                                  .videoThumbnailCache[att['path']];
                                                          final duration =
                                                              controller
                                                                  .videoDurationCache[att['path']];

                                                          thumb = Stack(
                                                            alignment: Alignment
                                                                .center,
                                                            children: [
                                                              if (thumbnailPath !=
                                                                  null)
                                                                Image.file(
                                                                  File(
                                                                    thumbnailPath,
                                                                  ),
                                                                  fit: BoxFit
                                                                      .cover,
                                                                  width: 64,
                                                                  height: 80,
                                                                )
                                                              else
                                                                Container(
                                                                  color: customColors
                                                                      .customTextFieldBorderColor,
                                                                  child: Center(
                                                                    child: Icon(
                                                                      Icons
                                                                          .videocam,
                                                                      size: 24,
                                                                      color: customColors
                                                                          .onBoardDescColor,
                                                                    ),
                                                                  ),
                                                                ),

                                                              Container(
                                                                decoration: BoxDecoration(
                                                                  color: Colors
                                                                      .black
                                                                      .withAlpha(
                                                                        100,
                                                                      ),
                                                                  shape: BoxShape
                                                                      .circle,
                                                                ),
                                                                padding:
                                                                    EdgeInsets.all(
                                                                      4,
                                                                    ),
                                                                child: Icon(
                                                                  Icons
                                                                      .play_arrow,
                                                                  size: 20,
                                                                  color: Colors
                                                                      .white,
                                                                ),
                                                              ),

                                                              if (duration !=
                                                                  null)
                                                                Positioned(
                                                                  bottom: 4,
                                                                  right: 4,
                                                                  child: Container(
                                                                    padding: EdgeInsets.symmetric(
                                                                      horizontal:
                                                                          4,
                                                                      vertical:
                                                                          2,
                                                                    ),
                                                                    decoration: BoxDecoration(
                                                                      color: Colors
                                                                          .black
                                                                          .withAlpha(
                                                                            180,
                                                                          ),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            3,
                                                                          ),
                                                                    ),
                                                                    child: Text(
                                                                      formatVideoDuration(
                                                                        duration,
                                                                      ),
                                                                      style: TextStyle(
                                                                        color: Colors
                                                                            .white,
                                                                        fontSize:
                                                                            8,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                            ],
                                                          );
                                                        } else {
                                                          thumb = Container(
                                                            padding:
                                                                const EdgeInsets.symmetric(
                                                                  horizontal: 6,
                                                                ),
                                                            child: Column(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .insert_drive_file,
                                                                  size: 36,
                                                                  color: customColors
                                                                      .onBoardTitleColor,
                                                                ),
                                                                const SizedBox(
                                                                  height: 4,
                                                                ),
                                                                Flexible(
                                                                  child: Text(
                                                                    att['name'] ??
                                                                        '',
                                                                    maxLines: 2,
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style: TextStyle(
                                                                      fontSize:
                                                                          10,
                                                                      color: customColors
                                                                          .onBoardTitleColor,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        }

                                                        return Stack(
                                                          alignment: Alignment
                                                              .topRight,
                                                          clipBehavior:
                                                              Clip.none,
                                                          children: [
                                                            Container(
                                                              clipBehavior:
                                                                  Clip.hardEdge,
                                                              width: 64,
                                                              height: 80,
                                                              decoration:
                                                                  BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                          8,
                                                                        ),
                                                                  ),
                                                              child: thumb,
                                                            ),
                                                            Positioned(
                                                              top: -8,
                                                              right: -8,
                                                              child: NehoCustomGlassEffectButton2(
                                                                height: 24,
                                                                width: 24,
                                                                padding: 5,
                                                                onTap: () {
                                                                  if (att['type'] ==
                                                                      'photo') {
                                                                    controller
                                                                        .removePhotoAt(
                                                                          att['index'],
                                                                        );
                                                                  } else if (att['type'] ==
                                                                      'video') {
                                                                    controller
                                                                        .videoThumbnailCache
                                                                        .remove(
                                                                          att['path'],
                                                                        );
                                                                    controller
                                                                        .videoDurationCache
                                                                        .remove(
                                                                          att['path'],
                                                                        );
                                                                    controller
                                                                        .removeVideoAt(
                                                                          att['index'],
                                                                        );
                                                                  } else {
                                                                    controller
                                                                        .removeFileAt(
                                                                          att['index'],
                                                                        );
                                                                  }

                                                                  final hasAny =
                                                                      controller
                                                                          .uploadedPhotos
                                                                          .isNotEmpty ||
                                                                      controller
                                                                          .uploadedVideos
                                                                          .isNotEmpty ||
                                                                      controller
                                                                          .uploadedFiles
                                                                          .isNotEmpty;
                                                                  controller
                                                                          .sendButton
                                                                          .value =
                                                                      hasAny;
                                                                  if (!hasAny) {
                                                                    controller
                                                                            .fileTypeInput
                                                                            .value =
                                                                        false;
                                                                  }
                                                                  controller
                                                                      .update();
                                                                },
                                                                imagePath:
                                                                    ImageConstants
                                                                        .closeIcon,
                                                              ),
                                                            ),
                                                          ],
                                                        ).paddingOnly(
                                                          right: 15,
                                                        );
                                                      }),
                                                    ).paddingOnly(top: 10),
                                                  ),
                                                );
                                              }),

                                              SizedBox(height: 8),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Expanded(
                                                    child: Column(
                                                      children: [
                                                        controller
                                                                .replyEnable
                                                                .value
                                                            ? Container(
                                                                padding:
                                                                    EdgeInsets.symmetric(
                                                                      vertical:
                                                                          12,
                                                                      horizontal:
                                                                          16,
                                                                    ),
                                                                decoration: BoxDecoration(
                                                                  color: customColors
                                                                      .customTextFieldBorderColor,
                                                                  border: Border(
                                                                    top: BorderSide(
                                                                      color:
                                                                          customColors
                                                                              .customTextFieldActiveBorderColor ??
                                                                          Colors
                                                                              .purpleAccent,
                                                                    ),
                                                                    left: BorderSide(
                                                                      color:
                                                                          customColors
                                                                              .customTextFieldActiveBorderColor ??
                                                                          Colors
                                                                              .purpleAccent,
                                                                    ),
                                                                    right: BorderSide(
                                                                      color:
                                                                          customColors
                                                                              .customTextFieldActiveBorderColor ??
                                                                          Colors
                                                                              .purpleAccent,
                                                                    ),
                                                                  ),
                                                                  borderRadius:
                                                                      BorderRadius.vertical(
                                                                        top: Radius.circular(
                                                                          16,
                                                                        ),
                                                                        bottom:
                                                                            Radius.circular(
                                                                              0,
                                                                            ),
                                                                      ),

                                                                ),

                                                                child: Row(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Expanded(
                                                                      child: Row(
                                                                        children: [
                                                                          Container(
                                                                            width:
                                                                                3,
                                                                            height:
                                                                                20,
                                                                            decoration: BoxDecoration(
                                                                              color: customColors.customTextFieldActiveBorderColor,
                                                                              borderRadius: BorderRadius.horizontal(
                                                                                left: Radius.circular(
                                                                                  30,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ).paddingSymmetric(
                                                                            horizontal:
                                                                                5,
                                                                          ),

                                                                          Expanded(
                                                                            child: RichText(
                                                                              maxLines: 1,
                                                                              overflow: TextOverflow.ellipsis,
                                                                              text: TextSpan(
                                                                                children: [
                                                                                  TextSpan(
                                                                                    text: AppConstants.replyMessageHint.tr,
                                                                                    style: TextStyle(
                                                                                      fontSize: 14,
                                                                                      fontFamily: FontConstant.archivoMedium,
                                                                                      color: customColors.onBoardDescColor,
                                                                                    ),
                                                                                  ),

                                                                                  const TextSpan(
                                                                                    text: "  ",
                                                                                  ),

                                                                                  TextSpan(
                                                                                    text: "${controller.replyingOfMessage.value} ",
                                                                                    style: TextStyle(
                                                                                      fontSize: 14,
                                                                                      fontFamily: FontConstant.archivoMedium,
                                                                                      color: customColors.onBoardTitleColor,
                                                                                    ),
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),

                                                                    InkWell(
                                                                      onTap: () {
                                                                        controller.replyEnable.value =
                                                                            false;
                                                                      },
                                                                      child: SvgPicture.asset(
                                                                        ImageConstants
                                                                            .closeIcon,
                                                                        colorFilter: ColorFilter.mode(
                                                                          customColors.onBoardTitleColor ??
                                                                              Colors.purpleAccent,
                                                                          BlendMode
                                                                              .srcIn,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              )
                                                            : SizedBox(),
                                                        NehoCustomTextFormField(
                                                          textEditingController:
                                                              controller
                                                                  .replyEnable
                                                                  .value
                                                              ? controller
                                                                    .replyMessageController
                                                              : controller
                                                                    .messageController,
                                                          focusNode: controller
                                                              .messageFocusNode,
                                                          hasFocus: controller
                                                              .messageFocusNode
                                                              .hasFocus,
                                                          textInputType:
                                                              TextInputType
                                                                  .text,
                                                          maxLine: 1,
                                                          textInputAction:
                                                              TextInputAction
                                                                  .done,
                                                          hintText: AppConstants
                                                              .message
                                                              .tr,
                                                          borderRadius: BorderRadius.vertical(
                                                            bottom:
                                                                Radius.circular(
                                                                  16,
                                                                ),
                                                            top:
                                                                controller
                                                                    .replyEnable
                                                                    .value
                                                                ? Radius.circular(
                                                                    0,
                                                                  )
                                                                : Radius.circular(
                                                                    16,
                                                                  ),
                                                          ),
                                                          onTextChanged: (value) {
                                                            controller
                                                                .sendButton
                                                                .value = value
                                                                .isNotEmpty;
                                                            controller
                                                                .onMessageTextChanged(
                                                                  value,
                                                                );
                                                            controller.update();
                                                          },
                                                          prefixIconPath:
                                                              controller
                                                                  .fileTypeInput
                                                                  .value
                                                              ? ImageConstants
                                                                    .chatKeyboardIcon
                                                              : ImageConstants
                                                                    .chatAddIcon,

                                                          prefixIconTap: () {
                                                            controller
                                                                .fileTypeInput
                                                                .value = !controller
                                                                .fileTypeInput
                                                                .value;
                                                            controller.update();
                                                          },
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Obx(
                                                    () =>
                                                        controller
                                                                .sendButton
                                                                .value ==
                                                            true
                                                        ? controller
                                                                  .sendMessagesLoader
                                                                  .value
                                                              ? Container(
                                                                  width: 56,
                                                                  height: 56,
                                                                  decoration: BoxDecoration(
                                                                    color: customColors
                                                                        .onBoardTitleColor,
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                          16,
                                                                        ),
                                                                  ),
                                                                  child: SvgPicture.asset(
                                                                    ImageConstants
                                                                        .chatSendIcon,
                                                                    colorFilter: ColorFilter.mode(
                                                                      customColors
                                                                              .onBoardDescColor ??
                                                                          Colors
                                                                              .grey,
                                                                      BlendMode
                                                                          .srcIn,
                                                                    ),
                                                                  ).paddingAll(18),
                                                                ).paddingOnly(
                                                                  left: 8,
                                                                )
                                                              : GestureDetector(
                                                                  onTap: () async {
                                                                    if (controller
                                                                            .replyEnable
                                                                            .value ==
                                                                        true) {
                                                                      final replyToId = controller
                                                                          .replyingOfMessageId
                                                                          .value;
                                                                      final replyText = controller
                                                                          .replyMessageController
                                                                          .text
                                                                          .trim();
                                                                      final replyToText = controller
                                                                          .replyingOfMessage
                                                                          .value;

                                                                      if (replyText
                                                                          .isEmpty) {
                                                                        return;
                                                                      }

                                                                      final tempMessageId =
                                                                          'temp_reply_${DateTime.now().millisecondsSinceEpoch}';
                                                                      final optimisticMessage = ChatMessage(
                                                                        id: tempMessageId,
                                                                        type: MessageType
                                                                            .text,
                                                                        text:
                                                                            replyText,
                                                                        timestamp:
                                                                            DateTime.now(),
                                                                        isSender:
                                                                            true,
                                                                        isReply:
                                                                            true,
                                                                        replyToMessageId:
                                                                            replyToId,
                                                                        replyToText:
                                                                            replyToText,
                                                                      );

                                                                      controller
                                                                          .chatMessages
                                                                          .insert(
                                                                            0,
                                                                            optimisticMessage,
                                                                          );
                                                                      controller
                                                                          .chatMessages
                                                                          .refresh();
                                                                      controller
                                                                          .update();

                                                                      if (controller
                                                                          .scrollController
                                                                          .hasClients) {
                                                                        controller.scrollController.animateTo(
                                                                          0,
                                                                          duration: Duration(
                                                                            milliseconds:
                                                                                300,
                                                                          ),
                                                                          curve:
                                                                              Curves.easeOut,
                                                                        );
                                                                      }

                                                                      controller
                                                                              .replyEnable
                                                                              .value =
                                                                          false;
                                                                      controller
                                                                              .replyingOfMessage
                                                                              .value =
                                                                          "";
                                                                      controller
                                                                              .replyingOfMessageId
                                                                              .value =
                                                                          "";
                                                                      controller
                                                                          .replyMessageController
                                                                          .clear();
                                                                      controller
                                                                              .sendButton
                                                                              .value =
                                                                          false;
                                                                      controller
                                                                          .update();

                                                                      controller
                                                                              .isMessageEditing
                                                                              .value =
                                                                          false;
                                                                      await controller.sendMessageDataAPI(
                                                                        context:
                                                                            context,
                                                                        conversationId:
                                                                            controller.conversationId,
                                                                        messageType:
                                                                            "text",
                                                                        replyToId:
                                                                            replyToId,
                                                                        messageText:
                                                                            replyText,
                                                                      );

                                                                    } else {
                                                                      controller
                                                                          .sendMessage();
                                                                    }
                                                                  },
                                                                  child: Container(
                                                                    width: 56,
                                                                    height: 56,
                                                                    decoration: BoxDecoration(
                                                                      color: customColors
                                                                          .onBoardTitleColor,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            16,
                                                                          ),
                                                                    ),
                                                                    child: SvgPicture.asset(
                                                                      ImageConstants
                                                                          .chatSendIcon,
                                                                      colorFilter: ColorFilter.mode(
                                                                        customColors.toggleColor ??
                                                                            Colors.purpleAccent,
                                                                        BlendMode
                                                                            .srcIn,
                                                                      ),
                                                                    ).paddingAll(18),
                                                                  ).paddingOnly(left: 8),
                                                                )
                                                        : GestureDetector(
                                                            onTap: () {
                                                              controller
                                                                      .audioView
                                                                      .value =
                                                                  true;
                                                              controller
                                                                  .toggleRecording();
                                                              controller
                                                                  .update();
                                                            },
                                                            child: Container(
                                                              width: 56,
                                                              height: 56,
                                                              decoration: BoxDecoration(
                                                                color: customColors
                                                                    .onBoardTitleColor,
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                      16,
                                                                    ),
                                                              ),
                                                              child: SvgPicture.asset(
                                                                ImageConstants
                                                                    .chatAudioIcon,
                                                                colorFilter: ColorFilter.mode(
                                                                  customColors
                                                                          .toggleColor ??
                                                                      Colors
                                                                          .purpleAccent,
                                                                  BlendMode
                                                                      .srcIn,
                                                                ),
                                                              ).paddingAll(18),
                                                            ).paddingOnly(left: 8),
                                                          ),
                                                  ),
                                                ],
                                              ),
                                              controller.fileTypeInput.value
                                                  ? SizedBox(height: 16)
                                                  : SizedBox(height: 5),
                                              Obx(() {
                                                return Visibility(
                                                  visible: controller
                                                      .fileTypeInput
                                                      .value,
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceAround,
                                                    children: [
                                                      Column(
                                                        children: [
                                                          GestureDetector(
                                                            onTap: () async =>
                                                                await controller
                                                                    .pickFilesFromDevice(),
                                                            child: Container(
                                                              width: 48,
                                                              height: 48,
                                                              decoration: BoxDecoration(
                                                                color: customColors
                                                                    .customTextFieldBorderColor,
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                      16,
                                                                    ),
                                                              ),
                                                              child: SvgPicture.asset(
                                                                ImageConstants
                                                                    .chatFileIcon,
                                                                colorFilter: ColorFilter.mode(
                                                                  customColors
                                                                          .onBoardTitleColor ??
                                                                      Colors
                                                                          .purpleAccent,
                                                                  BlendMode
                                                                      .srcIn,
                                                                ),
                                                              ).paddingAll(14),
                                                            ),
                                                          ),
                                                          SizedBox(height: 4),
                                                          CustomBaseTextWidget(
                                                            title: AppConstants
                                                                .files
                                                                .tr,
                                                            fontSize: 14,
                                                            fontFamily:
                                                                FontConstant
                                                                    .archivoMedium,
                                                            titleColor: customColors
                                                                .onBoardTitleColor,
                                                          ),
                                                        ],
                                                      ).paddingSymmetric(
                                                        vertical: 8,
                                                      ),
                                                      Column(
                                                        children: [
                                                          GestureDetector(
                                                            onTap: () async =>
                                                                await controller
                                                                    .pickFromCamera(),
                                                            child: Container(
                                                              width: 48,
                                                              height: 48,
                                                              decoration: BoxDecoration(
                                                                color: customColors
                                                                    .customTextFieldBorderColor,
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                      16,
                                                                    ),
                                                              ),
                                                              child: SvgPicture.asset(
                                                                ImageConstants
                                                                    .chatCameraIcon,
                                                                colorFilter: ColorFilter.mode(
                                                                  customColors
                                                                          .onBoardTitleColor ??
                                                                      Colors
                                                                          .purpleAccent,
                                                                  BlendMode
                                                                      .srcIn,
                                                                ),
                                                              ).paddingAll(14),
                                                            ),
                                                          ),
                                                          SizedBox(height: 4),
                                                          CustomBaseTextWidget(
                                                            title: AppConstants
                                                                .camera
                                                                .tr,

                                                            fontSize: 14,
                                                            fontFamily:
                                                                FontConstant
                                                                    .archivoMedium,
                                                            titleColor: customColors
                                                                .onBoardTitleColor,
                                                          ),
                                                        ],
                                                      ).paddingSymmetric(
                                                        vertical: 8,
                                                      ),
                                                      Column(
                                                        children: [
                                                          GestureDetector(
                                                            onTap: () async =>
                                                                await controller
                                                                    .pickFromGallery(),
                                                            child: Container(
                                                              width: 48,
                                                              height: 48,
                                                              decoration: BoxDecoration(
                                                                color: customColors
                                                                    .customTextFieldBorderColor,
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                      16,
                                                                    ),
                                                              ),
                                                              child: SvgPicture.asset(
                                                                ImageConstants
                                                                    .chatGalleryIcon,
                                                                colorFilter: ColorFilter.mode(
                                                                  customColors
                                                                          .onBoardTitleColor ??
                                                                      Colors
                                                                          .purpleAccent,
                                                                  BlendMode
                                                                      .srcIn,
                                                                ),
                                                              ).paddingAll(14),
                                                            ),
                                                          ),
                                                          SizedBox(height: 4),
                                                          CustomBaseTextWidget(
                                                            title: AppConstants
                                                                .gallery
                                                                .tr,
                                                            fontSize: 14,
                                                            fontFamily:
                                                                FontConstant
                                                                    .archivoMedium,
                                                            titleColor: customColors
                                                                .onBoardTitleColor,
                                                          ),
                                                        ],
                                                      ).paddingSymmetric(
                                                        vertical: 8,
                                                      ),
                                                      Column(
                                                        children: [
                                                          GestureDetector(
                                                            onTap: () async =>
                                                                await controller
                                                                    .pickVideoFromCamera(),
                                                            child: Container(
                                                              width: 48,
                                                              height: 48,
                                                              decoration: BoxDecoration(
                                                                color: customColors
                                                                    .customTextFieldBorderColor,
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                      16,
                                                                    ),
                                                              ),
                                                              child: SvgPicture.asset(
                                                                ImageConstants
                                                                    .chatVideoCallIcon,
                                                                colorFilter: ColorFilter.mode(
                                                                  customColors
                                                                          .onBoardTitleColor ??
                                                                      Colors
                                                                          .purpleAccent,
                                                                  BlendMode
                                                                      .srcIn,
                                                                ),
                                                              ).paddingAll(14),
                                                            ),
                                                          ),
                                                          SizedBox(height: 4),
                                                          CustomBaseTextWidget(
                                                            title: AppConstants
                                                                .video
                                                                .tr,
                                                            fontSize: 14,
                                                            fontFamily:
                                                                FontConstant
                                                                    .archivoMedium,
                                                            titleColor: customColors
                                                                .onBoardTitleColor,
                                                          ),
                                                        ],
                                                      ).paddingSymmetric(
                                                        vertical: 8,
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              }),
                                            ],
                                          ),
                                  );
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}


