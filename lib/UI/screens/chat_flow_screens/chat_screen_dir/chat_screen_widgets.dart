import 'dart:developer';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:neho_app/Infrastructure/Commons/Constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_text_form_field.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/chat_flow_screens/chat_screen_dir/chat_screen_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';


import 'full_screen_video_player_screen.dart';
import 'mixins/audio_message_player.dart';

class ChatScreenBottomSheet {
  static Future<void> showMoreGlassBottomSheet({
    required BuildContext context,
    required Widget child,
    double? height,
    bool? closeHide = false,
    String? title,
    String? subtitle,
  }) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,

      builder: (navigatorContext) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;

        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: GlassContainer(
            height: height,
            width: MediaQuery.of(context).size.width,
            gradient: LinearGradient(
              colors: [Colors.white.withValues(alpha: 0.6), Colors.white.withValues(alpha: 0.4), Colors.white.withValues(alpha: 0.2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderGradient: LinearGradient(
              colors: [
                Colors.white.withValues(alpha: 0.4),
                Colors.white.withValues(alpha: 0.2),
                Colors.transparent,
                Colors.white.withValues(alpha: 0.4),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              stops: const [0.0, 0.5, 0.6, 1.0],
            ),
            blur: 10.0,
            borderWidth: 1,
            shadowColor: Colors.transparent,
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),

            child: Column(
              children: [

                Padding(
                  padding: const EdgeInsets.only(top: 8.0, bottom: 2),
                  child: Container(
                    width: 40,
                    height: 6,
                    decoration: ShapeDecoration(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
                      color: customColors.toggleColor?.withValues(alpha: 0.6),
                    ),
                  ),
                ),


                closeHide == false
                    ? Container(
                        height: 64,
                        padding: const EdgeInsets.only(right: 16, left: 16, top: 4),
                        child: Row(
                          mainAxisAlignment: title != null ? MainAxisAlignment.spaceBetween : MainAxisAlignment.end,
                          children: [
                            SizedBox(
                              height: subtitle != null ? null : 50,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  title != null
                                      ? CustomBaseTextWidget(
                                          title: title,
                                          titleColor: customColors.onBoardTitleColor,
                                          fontFamily: FontConstant.archivoMedium,
                                          fontSize: 20,
                                        )
                                      : SizedBox(),
                                  subtitle != null
                                      ? CustomBaseTextWidget(
                                          title: subtitle,
                                          titleColor: customColors.onBoardTitleColor,
                                          fontFamily: FontConstant.archivoMedium,
                                          fontSize: 14,
                                        ).paddingSymmetric(vertical: 5)
                                      : SizedBox(),
                                ],
                              ),
                            ),
                            NehoCustomGlassEffectButton2(onTap: () => Navigator.pop(navigatorContext), imagePath: ImageConstants.closeIcon),
                          ],
                        ),
                      )
                    : SizedBox(height: 16),

                Expanded(
                  child: SingleChildScrollView(padding: const EdgeInsets.symmetric(horizontal: 16), child: child),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Future<void> blockSheet(BuildContext context) {
    final controller = Get.find<ChatScreenController>();
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return showMoreGlassBottomSheet(
      context: context,
      height: 400,
      child: Column(
        children: [
          Column(
            children: [
              Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
                clipBehavior: Clip.hardEdge,
                child:controller.item!.otherUserPhotoUrl != null
                    ? Image.network(
                  controller.item!.otherUserPhotoUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Icon(Icons.person, size: 40),
                )
                    : Icon(Icons.person, size: 40),
              ).paddingOnly(top: 24, bottom: 16),
              CustomBaseTextWidget(
                title: "${AppConstants.block.tr} ${controller.item!.otherUserName} ?",
                titleColor: customColors.onBoardTitleColor,
                fontFamily: FontConstant.archivoSemiBold,
                fontSize: 24,
              ),
              CustomBaseTextWidget(
                title: AppConstants.blockDes.tr,
                titleColor: customColors.onBoardDescColor,
                fontSize: 16,
                titleTextAlign: TextAlign.center,
                fontFamily: FontConstant.archivoRegular,
              ).paddingOnly(top: 4, bottom: 24, left: 10, right: 10),
            ],
          ),
          NehoCustomButton(
            isPrimary: true,
            onCustomButtonTap: () {

              controller.block.value = true;
              Get.back();
              controller.update();
              controller.callBlockUserAPI(context: context,blockUserRequestModel: {
                "reason": "Inappropriate behavior",
                "user_id": controller.item!.otherUserId
              });
            },titleColor: Colors.white,
            color: customColors.redColor,
            buttonText: AppConstants.block.tr,
          ).paddingSymmetric(vertical: 16),
        ],
      ),
    );
  }
}
void showMessageActionsPopup({
  required BuildContext context,
  required GlobalKey messageKey,
  required Widget messageWidget,
  required bool isSender,
  required bool showImage,
  List<String>? allImages,
  List<String>? allVideos,
  String? message,
  required String messageId,
})
{
  final controller = Get.find<ChatScreenController>();
  final overlay = Overlay.of(context);
  late OverlayEntry entry;
  late OverlayEntry editEntry;
  late OverlayEntry showFullImage;

  final RenderBox box =
  messageKey.currentContext!.findRenderObject() as RenderBox;

  final Offset messageOffset = box.localToGlobal(Offset.zero);
  final Size messageSize = box.size;
  final Size screenSize = MediaQuery.of(context).size;

  final double popupHeight = !isSender ? 122 : 154;
  const double popupWidth = 154;
  const double gap = 8;

  final double spaceBelow =
      screenSize.height - (messageOffset.dy + messageSize.height + 80);
  final bool showAbove = spaceBelow < popupHeight + 20;

  final double popupTop = showAbove
      ? messageOffset.dy - popupHeight - gap
      : messageOffset.dy + messageSize.height + gap;

  final customColors = Theme.of(context).extension<MyCustomColors>()!;
  final images = allImages ?? [];

  final double popupLeft = isSender
      ? (messageOffset.dx + messageSize.width - popupWidth)
      : messageOffset.dx;

  entry = OverlayEntry(
    builder: (_) {
      return Material(
        color: Colors.transparent,
        child: Stack(
          children: [
            GestureDetector(
              onTap: () => entry.remove(),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  color: customColors.onBoardTitleColor?.withValues(
                    alpha: 0.25,
                  ),
                ),
              ),
            ),

            Positioned(
              left: messageOffset.dx,
              top: messageOffset.dy,
              width: messageSize.width,
              child: Material(color: Colors.transparent, child: messageWidget),
            ),

            Positioned(
              left: popupLeft,
              top: popupTop,
              child: Material(
                color: Colors.transparent,
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: const Duration(milliseconds: 280),
                  curve: Curves.easeOutBack,
                  builder: (context, scale, child) {
                    return Transform.scale(
                      scale: scale,
                      alignment: isSender
                          ? Alignment.topRight
                          : Alignment.topLeft,
                      child: Opacity(
                        opacity: scale.clamp(0.0, 1.0),
                        child: child,
                      ),
                    );
                  },
                  child: NehoCustomGlassContainer(
                    height: popupHeight,
                    width: popupWidth,
                    glassPadding: const EdgeInsets.all(8),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        if (isSender)
                          popupItem(
                            AppConstants.editMessage.tr,
                            ImageConstants.chatEditMessageIcon,
                                () {
                              controller.isMessageEditing.value = true;
                              controller.editMessageController.text = message
                                  .toString();
                              entry.remove();
                              overlay.insert(editEntry);
                              Future.delayed(Duration(milliseconds: 300), () {
                                controller.editMessageFocusNode.requestFocus();
                              });
                            },
                            context,
                          ),
                        if (isSender) const Divider(),

                        popupItem(
                          AppConstants.reply.tr,
                          ImageConstants.chatReplyIcon,
                              () {
                            controller.replyingOfMessage.value = message!;
                            controller.replyingOfMessageId.value = messageId;
                            controller.replyEnable.value = true;
                            entry.remove();
                          },
                          context,
                        ),
                        const Divider(),

                        popupItem(
                          AppConstants.copyText.tr,
                          ImageConstants.chatCopyTextIcon,
                              () {
                            Clipboard.setData(
                              ClipboardData(text: message.toString()),
                            );
                            entry.remove();
                          },
                          context,
                        ),
                        const Divider(),

                        popupItem(
                          AppConstants.deleteMessage.tr,
                          ImageConstants.chatDeleteMessageIcon,
                              () {
                            entry.remove();
                            ChatScreenBottomSheet.showMoreGlassBottomSheet(
                              context: context,
                              height: isSender ? 526 : 460,
                              child: Column(
                                children: [
                                  Column(
                                    children: [
                                      SizedBox(height: 50),
                                      Container(
                                        height: 123,
                                        width: 148,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        clipBehavior: Clip.hardEdge,
                                        child: SvgPicture.asset(
                                          ImageConstants.deleteRedIcon,
                                        ),
                                      ).paddingSymmetric(vertical: 16),
                                      CustomBaseTextWidget(
                                        title:
                                        AppConstants.deleteMessageTitle.tr,
                                        titleColor:
                                        customColors.onBoardTitleColor,
                                        fontFamily:
                                        FontConstant.archivoSemiBold,
                                        fontSize: 24,
                                      ),
                                      CustomBaseTextWidget(
                                        title: AppConstants.deleteMessageDes.tr,
                                        titleColor:
                                        customColors.onBoardTitleColor,
                                        fontSize: 16,
                                        titleTextAlign: TextAlign.center,
                                        fontFamily: FontConstant.archivoRegular,
                                      ).paddingOnly(
                                        top: 4,
                                        bottom: 24,
                                        left: 10,
                                        right: 10,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 16),
                                  isSender
                                      ? NehoCustomButton(
                                    isPrimary: true,
                                    onCustomButtonTap: () {
                                      log(messageId);
                                      controller.deleteMassageAPI(
                                        messageId: messageId,
                                        context: context,
                                        blockUserRequestModel: {
                                          "delete_type":
                                          "delete_for_everyone",
                                        },
                                      );
                                    },
                                    buttonText: AppConstants
                                        .deleteFromEveryone
                                        .tr,
                                  ).paddingOnly(bottom: 10)
                                      : SizedBox(),
                                  NehoCustomButton(
                                    isPrimary: true,
                                    onCustomButtonTap: () {
                                      controller.deleteMassageAPI(
                                        messageId: messageId,
                                        context: context,
                                        blockUserRequestModel: {
                                          "delete_type": "delete_for_me",
                                        },
                                      );
                                    },titleColor: Colors.white,
                                    color: customColors.redColor,
                                    buttonText: AppConstants.deleteFromMe.tr,
                                  ).paddingOnly(bottom: 16),
                                ],
                              ),
                            );
                          },
                          context,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
  editEntry = OverlayEntry(
    builder: (overlayContext) {
      return Material(
        color: Colors.transparent,
        child: Stack(
          children: [
            GestureDetector(
              onTap: () => editEntry.remove(),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  color: customColors.onBoardTitleColor?.withValues(
                    alpha: 0.25,
                  ),
                ),
              ),
            ),

            Positioned(
              child: Container(
                height: MediaQuery.of(context).size.height * 0.13,
                width: double.infinity,
                decoration: BoxDecoration(color: customColors.brandColor),
                child: Row(
                  children: [
                    NehoCustomGlassEffectButton(
                      onTap: () {
                        controller.editMessageFocusNode.unfocus();
                        controller.isMessageEditing.value = false;
                        controller.editMessageController.clear();

                        Future.delayed(Duration(milliseconds: 100), () {
                          editEntry.remove();
                        });
                      },
                      imagePath: ImageConstants.backIcon,
                    ).paddingSymmetric(horizontal: 16),
                    SizedBox(width: 12),
                    CustomBaseTextWidget(
                      title: AppConstants.editMessage.tr,
                      fontFamily: FontConstant.archivoMedium,
                      fontSize: 24,
                      titleColor: customColors.onBoardTitleColor,
                    ),
                  ],
                ).paddingOnly(top: 20),
              ),
            ),
            AnimatedPositioned(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOut,
              left: 0,
              right: 0,

              bottom: MediaQuery.of(overlayContext).viewInsets.bottom,

              child: SafeArea(
                bottom: true,
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      messageWidget.paddingSymmetric(horizontal: 16),
                      NehoCustomGlassContainer(
                        width: double.infinity,

                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Expanded(
                                  child: Obx(() {
                                    return NehoCustomTextFormField(
                                      textEditingController:
                                      controller.editMessageController,
                                      focusNode:
                                      controller.editMessageFocusNode,
                                      hasFocus: controller
                                          .editMessageFocusNode
                                          .hasFocus,
                                      textInputType: TextInputType.text,
                                      maxLine: 1,
                                      textInputAction: TextInputAction.done,
                                      hintText: AppConstants.message.tr,
                                      onTextChanged: (value) {
                                        controller.sendButton.value =
                                            value.isNotEmpty;
                                        controller.onMessageTextChanged(value);
                                        controller.update();
                                      },
                                      prefixIconPath:
                                      controller.fileTypeInput.value
                                          ? ImageConstants.chatKeyboardIcon
                                          : ImageConstants.chatAddIcon,
                                    );
                                  }),
                                ),

                                controller.sendMessagesLoader.value
                                    ? Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    color: customColors.onBoardTitleColor,
                                    borderRadius: BorderRadius.circular(
                                      16,
                                    ),
                                  ),
                                  child: SvgPicture.asset(
                                    ImageConstants.chatSendIcon,
                                    colorFilter: ColorFilter.mode(
                                      customColors.toggleColor ??
                                          Colors.purpleAccent,
                                      BlendMode.srcIn,
                                    ),
                                  ).paddingAll(18),
                                ).paddingOnly(left: 8)
                                    : GestureDetector(
                                  onTap: () async {
                                    controller.editMessageFocusNode
                                        .unfocus();
                                    debugPrint("🔘 Send button tapped");


                                    controller.isMessageEditing.value =
                                    false;
                                    controller.sendMessageDataAPI(
                                      context: context,
                                      conversationId:
                                      controller.conversationId,
                                      messageType: "text",
                                      messageId: messageId,
                                      messageText: controller
                                          .editMessageController
                                          .text,
                                    );
                                    controller.update();
                                    controller.isMessageEditing.value =
                                    false;
                                    controller.editMessageController
                                        .clear();
                                    await Future.delayed(
                                      Duration(milliseconds: 100),
                                    );
                                    editEntry.remove();
                                  },
                                  child: Container(
                                    width: 56,
                                    height: 56,
                                    decoration: BoxDecoration(
                                      color:
                                      customColors.onBoardTitleColor,
                                      borderRadius: BorderRadius.circular(
                                        16,
                                      ),
                                    ),
                                    child: SvgPicture.asset(
                                      ImageConstants.chatSendIcon,
                                      colorFilter: ColorFilter.mode(
                                        customColors.toggleColor ??
                                            Colors.purpleAccent,
                                        BlendMode.srcIn,
                                      ),
                                    ).paddingAll(18),
                                  ).paddingOnly(left: 8),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );

  int currentImageIndex = 0;

  showFullImage = OverlayEntry(
    builder: (imageContext) {
      return Material(
        color: Colors.transparent,
        child: Stack(
          children: [
            GestureDetector(
              onTap: () => showFullImage.remove(),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  color: customColors.brandColor?.withValues(alpha: 0.25),
                ),
              ),
            ),
            Positioned(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      NehoCustomGlassEffectButton(
                        onTap: () {
                          showFullImage.remove();
                        },
                        imagePath: ImageConstants.backIcon,
                      ).paddingSymmetric(horizontal: 16),

                      NehoCustomGlassEffectButton(
                        onTap: () async {
                          try {
                            final currentImage = images.length == 1
                                ? images[0]
                                : images[currentImageIndex];

                            Get.dialog(
                              Center(child: CircularProgressIndicator()),
                              barrierDismissible: false,
                            );

                            await controller.downloadImage(
                              currentImage,
                              context,
                            );

                            Get.back();

                            Get.snackbar(
                              'Success',
                              'Image downloaded successfully',
                              backgroundColor: customColors.onBoardTitleColor
                                  ?.withAlpha(8),
                              colorText: customColors.toggleColor,
                              snackPosition: SnackPosition.BOTTOM,
                              margin: EdgeInsets.all(16),
                              duration: Duration(seconds: 2),
                            );
                          } catch (e) {
                            if (Get.isDialogOpen ?? false) Get.back();

                            Get.snackbar(
                              'Error',
                              'Failed to download image: $e',
                              backgroundColor: customColors.redColor?.withAlpha(
                                8,
                              ),
                              colorText: Colors.white,
                              snackPosition: SnackPosition.BOTTOM,
                              margin: EdgeInsets.all(16),
                              duration: Duration(seconds: 3),
                            );
                          }
                        },
                        imagePath: ImageConstants.downloadIcon,
                      ).paddingSymmetric(horizontal: 16),
                    ],
                  ).paddingOnly(top: 46, bottom: 16),

                  images.length == 1
                      ? ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: images[0].startsWith('http')
                        ? Image.network(
                      images[0],
                      width: 332,
                      height: 480,
                      fit: BoxFit.cover,
                    )
                        : Image.file(
                      File(images[0]),
                      width: 332,
                      height: 480,
                      fit: BoxFit.cover,
                    ),
                  ).paddingSymmetric(vertical: 70)
                      : StatefulBuilder(
                    builder: (imageContext, setState) {
                      return Stack(
                        alignment: Alignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child:
                            images[currentImageIndex].startsWith(
                              'http',
                            )
                                ? Image.network(
                              images[currentImageIndex],
                              width: 332,
                              height: 480,
                              fit: BoxFit.cover,
                            )
                                : Image.file(
                              File(images[currentImageIndex]),
                              width: 332,
                              height: 480,
                              fit: BoxFit.cover,
                            ),
                          ),

                          Positioned.fill(
                            child: Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              children: [
                                if (currentImageIndex > 0)
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        currentImageIndex--;
                                      });
                                    },
                                    child: Container(
                                      width: 100,
                                      height: 480,
                                      color: Colors.transparent,
                                      child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: Container(
                                          margin: EdgeInsets.only(
                                            left: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.black.withAlpha(
                                              5,
                                            ),
                                            shape: BoxShape.circle,
                                          ),
                                          child: IconButton(
                                            icon: Icon(
                                              Icons.arrow_back_ios_new,
                                              color: Colors.white,
                                            ),
                                            onPressed: () {
                                              setState(() {
                                                currentImageIndex--;
                                              });
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                else
                                  SizedBox(width: 100),

                                if (currentImageIndex < images.length - 1)
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        currentImageIndex++;
                                      });
                                    },
                                    child: Container(
                                      width: 100,
                                      height: 480,
                                      color: Colors.transparent,
                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        child: Container(
                                          margin: EdgeInsets.only(
                                            right: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.black.withAlpha(
                                              5,
                                            ),
                                            shape: BoxShape.circle,
                                          ),
                                          child: IconButton(
                                            icon: Icon(
                                              Icons.arrow_forward_ios,
                                              color: Colors.white,
                                            ),
                                            onPressed: () {
                                              setState(() {
                                                currentImageIndex++;
                                              });
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                else
                                  SizedBox(width: 100),
                              ],
                            ),
                          ),

                          Positioned(
                            top: 8,
                            right: 8,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withAlpha(6),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text(
                                '${currentImageIndex + 1}/${images.length}',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ).paddingSymmetric(vertical: 70),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );

  if (showImage && images.isNotEmpty) {
    overlay.insert(showFullImage);
  } else {
    overlay.insert(entry);
  }
}

Widget popupItem(
    String title,
    String image,
    VoidCallback onTap,
    BuildContext context,
    )
{
  final customColors = Theme.of(context).extension<MyCustomColors>()!;
  return GestureDetector(
    onTap: onTap,
    child: Row(
      children: [
        SvgPicture.asset(
          image,
          colorFilter: ColorFilter.mode(
            image != ImageConstants.chatDeleteMessageIcon
                ? customColors.onBoardTitleColor ?? Colors.black
                : customColors.redColor ?? Colors.red,
            BlendMode.srcIn,
          ),
        ),
        const SizedBox(width: 8),
        CustomBaseTextWidget(
          title: title,
          fontSize: 14,
          fontFamily: FontConstant.archivoMedium,
          titleColor: image != ImageConstants.chatDeleteMessageIcon
              ? customColors.onBoardTitleColor
              : customColors.redColor,
        ),
      ],
    ),
  );
}

Widget buildChatMessageBubble(ChatMessage chatMessage, BuildContext context)
{
  final customColors = Theme.of(context).extension<MyCustomColors>()!;
  if (chatMessage.isSystemMessage) {
    return Center(
      child: CustomBaseTextWidget(
        title: chatMessage.text ?? '',
        fontSize: 12,
        fontFamily: FontConstant.archivoRegular,
        titleColor: customColors.onBoardDescColor,
        titleTextAlign: TextAlign.center,
      ),
    );
  }
  final bubbleDecoration = BoxDecoration(
    color: chatMessage.isSender
        ? customColors.loginUpperBgColor
        : customColors.customTextFieldFilledColor,
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(12),
      topRight: Radius.circular(12),
      bottomLeft: Radius.circular(chatMessage.isSender ? 12 : 0),
      bottomRight: Radius.circular(chatMessage.isSender ? 0 : 12),
    ),
  );

  return Align(
    alignment: chatMessage.isSender
        ? Alignment.centerRight
        : Alignment.centerLeft,
    child: Container(
      constraints: const BoxConstraints(maxWidth: 280),
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: bubbleDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (chatMessage.isReply && chatMessage.replyToText != null)
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: customColors.customTextFieldBorderColor,
                // color: chatMessage.isSender
                //     ? customColors.customTextFieldFilledColor?.withValues(
                //   alpha: 0.3,
                // )
                //     : customColors.loginUpperBgColor?.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset(
                    ImageConstants.chatReplyIcon,
                    colorFilter: ColorFilter.mode(
                      customColors.onBoardDescColor!,
                      BlendMode.srcIn,
                    ),
                  ).paddingSymmetric(horizontal: 4, vertical: 2),
                  Container(
                    height: 20,
                    width: 3,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.horizontal(
                        left: Radius.circular(30),
                      ),
                      color: customColors.purpuleColor,
                    ),
                  ).paddingSymmetric(horizontal: 4),

                  CustomBaseTextWidget(
                    title: chatMessage.replyToText!,
                    fontSize: 14,
                    maxLine: 2,
                    textOverflow: TextOverflow.ellipsis,
                    fontFamily: FontConstant.archivoMedium,
                    titleColor: customColors.onBoardTitleColor,
                  ).paddingSymmetric(horizontal: 8),
                ],
              ),
            ),

          if (chatMessage.type == MessageType.text)
            CustomBaseTextWidget(
              title: chatMessage.text ?? '',
              fontSize: 14,
              fontFamily: FontConstant.archivoMedium,
              titleColor: customColors.onBoardTitleColor,
            ).paddingSymmetric(vertical: 8, horizontal: 12),

          if (chatMessage.type == MessageType.audio)
            AudioMessagePlayer(message: chatMessage, colors: customColors),

          if (chatMessage.type == MessageType.image)
            buildImageMessage(
              chatMessage,
            ).paddingAll(chatMessage.attachments!.length == 1 ? 0 : 8),

          if (chatMessage.type == MessageType.video)
            buildVideoMessage(chatMessage, customColors, context).paddingAll(8),

          if (chatMessage.type == MessageType.file)
            buildFileMessage(chatMessage, customColors),

          if (chatMessage.type == MessageType.mixed)
            buildMixedMessage(chatMessage, customColors).paddingAll(8),

        ],
      ),
    ),
  );
}

Widget buildImageMessage(ChatMessage message)
{
  final images = message.attachments ?? [];
  return Wrap(
    spacing: 4,
    runSpacing: 4,
    children: images.take(4).map((path) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: path.startsWith('http')
            ? Image.network(
          path,
          width: images.length == 1 ? 200 : 90,
          height: images.length == 1 ? 200 : 90,
          fit: BoxFit.cover,
        )
            : Image.file(
          File(path),
          width: images.length == 1 ? 200 : 90,
          height: images.length == 1 ? 200 : 90,
          fit: BoxFit.cover,
        ),
      );
    }).toList(),
  );
}

Widget buildVideoMessage(
    ChatMessage message,
    MyCustomColors colors,
    BuildContext context,
    )
{
  final customColors = Theme.of(context).extension<MyCustomColors>()!;
  final controller = Get.find<ChatScreenController>();

  final thumbnailPath =
      message.thumbnailPath ??
          controller.videoThumbnailCache[message.filePath ?? ''];
  final duration =
      message.videoDuration ??
          controller.videoDurationCache[message.filePath ?? ''];

  return GestureDetector(
    onTap: () {
      if (message.uploadStatus == UploadStatus.completed ||
          message.uploadStatus == null) {
        List<String> videoUrls;

        if (message.attachments != null && message.attachments!.isNotEmpty) {
          videoUrls = message.attachments!;
        } else if (message.filePath != null) {
          videoUrls = [message.filePath!];
        } else {
          return;
        }

        Get.to(
              () => FullScreenVideoPlayerScreen(),
          arguments: videoUrls,
          transition: Transition.fadeIn,
          duration: Duration(milliseconds: 300),
        );
      }
    },
    child: Container(
      width: 200,
      height: 150,
      decoration: BoxDecoration(
        color: customColors.customTextFieldBorderColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (thumbnailPath != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.file(
                File(thumbnailPath),
                width: 200,
                height: 150,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Icon(
                  Icons.videocam,
                  size: 48,
                  color: customColors.onBoardDescColor,
                ),
              ),
            )
          else
            Icon(
              Icons.videocam,
              size: 48,
              color: customColors.onBoardDescColor,
            ),

          if (message.uploadStatus == UploadStatus.uploading)
            Container(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 7),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    strokeWidth: 4,
                    valueColor: AlwaysStoppedAnimation(Colors.white),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Uploading...',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            )
          else if (message.uploadStatus == UploadStatus.failed)
            Container(
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 7),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, color: Colors.white, size: 40),
                  SizedBox(height: 4),
                  Text(
                    'Upload Failed',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 4),
                  GestureDetector(
                    onTap: () => controller.retryVideoUpload(message),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Retry',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          else ...[
              Container(
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 3),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),

              Container(
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 6),
                  shape: BoxShape.circle,
                ),
                padding: EdgeInsets.all(8),
                child: Icon(Icons.play_arrow, size: 40, color: Colors.white),
              ),

              if (duration != null)
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 7),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      formatVideoDuration(duration),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
            ],
        ],
      ),
    ),
  );
}

String formatVideoDuration(int seconds) {
  final minutes = seconds ~/ 60;
  final remainingSeconds = seconds % 60;
  return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
}

Widget buildFileMessage(ChatMessage message, MyCustomColors colors) {
  return Container(
    padding: EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: colors.customTextFieldBorderColor?.withValues(alpha: 0.3),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.insert_drive_file,
          color: colors.onBoardTitleColor,
          size: 32,
        ),
        SizedBox(width: 12),
        Flexible(
          child: CustomBaseTextWidget(
            title: message.fileName ?? 'File',
            fontSize: 14,
            fontFamily: FontConstant.archivoMedium,
            titleColor: colors.onBoardTitleColor,
          ),
        ),
      ],
    ),
  );
}

Widget buildMixedMessage(ChatMessage message, MyCustomColors colors) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (message.text != null && message.text!.isNotEmpty)
        CustomBaseTextWidget(
          title: message.text!,
          fontSize: 14,
          fontFamily: FontConstant.archivoMedium,
          titleColor: colors.onBoardTitleColor,
        ),
      if (message.text != null && message.text!.isNotEmpty) SizedBox(height: 8),
      if (message.attachments != null && message.attachments!.isNotEmpty)
        Wrap(
          spacing: 4,
          runSpacing: 4,
          children: message.attachments!.take(3).map((path) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.file(
                File(path),
                width: 70,
                height: 70,
                fit: BoxFit.cover,
              ),
            );
          }).toList(),
        ),
    ],
  );
}

String formatDuration(int seconds) {
  final m = (seconds ~/ 60).toString().padLeft(2, '0');
  final s = (seconds % 60).toString().padLeft(2, '0');
  return '$m:$s';
}

String formatDateSeparator(DateTime date) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final yesterday = today.subtract(Duration(days: 1));
  final messageDate = DateTime(date.year, date.month, date.day);

  if (messageDate == today) {
    return "Today";
  } else if (messageDate == yesterday) {
    return "Yesterday";
  } else if (now.difference(messageDate).inDays < 7) {
    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return days[date.weekday - 1];
  } else {
    return "${date.day}/${date.month}/${date.year}";
  }
}
