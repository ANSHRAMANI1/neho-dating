import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_text_form_field.dart';
import 'package:neho_app/UI/screens/profile_inner_flow_screens_dir/profile_inner_common_widgets.dart';
import 'package:neho_app/UI/screens/voice_call_flow/call_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/validator_constant.dart';
import 'package:neho_app/infrastructure/shared/network/no_internet_view.dart';
import 'package:url_launcher/url_launcher.dart';
import 'chat_profile_widgets.dart';
import 'chat_profile_screen_controller.dart';

class ChatProfileScreen extends GetView<ChatProfileScreenController> {
  const ChatProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChatProfileScreenController>(
      init: ChatProfileScreenController(
        authenticationAPIRepository: Get.find(),
      ),
      builder: (ChatProfileScreenController controller) {
        if (controller.conversationsDetailLoader.value ||
            controller.getConversationsDetailDataResponseModel == null) {
          return Scaffold(
            backgroundColor: Theme.of(
              context,
            ).extension<MyCustomColors>()!.brandColor,
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return NoInternet(
          widget: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: Scaffold(
              backgroundColor: customColors.brandColor,
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      height: 354,

                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.vertical(
                          bottom: Radius.circular(16),
                        ),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            customColors.lightPurpleColor ?? Colors.white,
                            customColors.mediumPurpleColor ??
                                Colors.purpleAccent,
                            customColors.mediumPurpleColor ??
                                Colors.purpleAccent,
                          ],
                        ),
                        color: customColors.loginUpperBgColor,
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            top: -120,
                            child: Image.asset(
                              // Theme.of(context).brightness ==
                              //         Brightness.light
                              //     ? ImageConstants.lightOnboardBg
                              //     ?
                                  ImageConstants.lightOnboardBg
                                  // : ImageConstants.darkOnboardBg,
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: MediaQuery.of(context).padding.top,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  NehoCustomGlassEffectButton2(
                                    onTap: () {
                                      Get.back();
                                    },
                                    imagePath: ImageConstants.backIcon,iconColor: Colors.black,
                                  ),
                                ],
                              ).paddingSymmetric(horizontal: 16, vertical: 16),
                              CustomInkWell(
                                onTap: () {
                                  Get.toNamed(
                                    RoutesConstants.chatProfileScreen,
                                  );
                                },
                                child: Container(
                                  width: 82,
                                  height: 82,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color:
                                          customColors.purpuleColor ??
                                          Colors.purpleAccent,
                                      width: 2,
                                    ),
                                  ),
                                  child: ClipRRect(
                                    clipBehavior: Clip.hardEdge,
                                    borderRadius: BorderRadius.circular(100),
                                    child: Image.network(
                                      controller
                                          .getConversationsDetailDataResponseModel!
                                          .otherUserPhotoUrl
                                          .toString(),
                                      fit: BoxFit.cover,
                                      alignment: Alignment.topCenter,
                                    ),
                                  ),
                                ),
                              ).paddingOnly(bottom: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  CustomBaseTextWidget(
                                    title: controller
                                        .getConversationsDetailDataResponseModel!
                                        .otherUserName
                                        .toString(),
                                    fontSize: 20,
                                    fontFamily: FontConstant.archivoSemiBold,
                                    titleColor:  Colors.black,
                                  ),
                                  CustomBaseTextWidget(
                                    title: controller
                                        .getConversationsDetailDataResponseModel!
                                        .otherUserUsername
                                        .toString(),
                                    fontSize: 15,
                                    fontFamily: FontConstant.archivoMedium,
                                    titleColor: customColors.onBoardDescColor,
                                  ),
                                ],
                              ).paddingOnly(bottom: 24),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SizedBox(width: 8),
                                  NehoCustomGlassEffectButtonProfile(
                                    onTap: () {
                                      Get.back();
                                    },
                                    imagePath: ImageConstants.chatMessagesIcon,iconColor: Colors.black,
                                  ),
                                  SizedBox(width: 8),
                                  Obx(() {
                                    return NehoCustomGlassEffectButtonProfile(
                                      onTap: () async {
                                              final callController =
                                                  Get.find<CallController>();
                                              await callController.startAudioCall(
                                                userId: controller
                                                    .getConversationsDetailDataResponseModel!
                                                    .otherUserId!,
                                                userName: controller
                                                    .getConversationsDetailDataResponseModel!
                                                    .otherUserName!,
                                                userImage: controller
                                                    .getConversationsDetailDataResponseModel!
                                                    .otherUserPhotoUrl!,
                                                conversationId: controller.conversationId,
                                                context: context
                                              );
                                            },
                                      imagePath: ImageConstants.chatCallIcon,iconColor: Colors.black,
                                    );
                                  }),
                                  SizedBox(width: 8),
                                  Obx(() {
                                    return NehoCustomGlassEffectButtonProfile(
                                      onTap: () async {
                                              final callController =
                                                  Get.find<CallController>();
                                              await callController.startVideoCall(
                                                userId: controller
                                                    .getConversationsDetailDataResponseModel!
                                                    .otherUserId!,
                                                userName: controller
                                                    .getConversationsDetailDataResponseModel!
                                                    .otherUserName!,
                                                userImage: controller
                                                    .getConversationsDetailDataResponseModel!
                                                    .otherUserPhotoUrl!,
                                                conversationId: controller.conversationId,
                                                context: context
                                              );
                                            },
                                      imagePath:
                                          ImageConstants.chatVideoCallIcon,iconColor: Colors.black,
                                    );
                                  }),
                                  SizedBox(width: 8),
                                  NehoCustomGlassEffectButtonProfile(
                                    onTap: () {
                                      ChatProfileBottomSheet.showNehoChatHomeGlassBottomSheet(
                                        context: context,
                                        height: 324,
                                        closeHide: true,
                                        child: Column(
                                          children: [
                                            NehoCustomButton(
                                              buttonText:
                                                  controller
                                                          .getConversationsDetailDataResponseModel
                                                          ?.isFavorite ==
                                                      true
                                                  ? AppConstants
                                                        .removeFromFavorites
                                                        .tr
                                                  : AppConstants
                                                        .addToFavorites
                                                        .tr,
                                              secondary: true,
                                              onCustomButtonTap: () {
                                                controller.toggleFavorite(
                                                  context: context,
                                                );
                                                Get.back();
                                              },
                                            ),
                                            SizedBox(height: 12),
                                            NehoCustomButton(
                                              buttonText:
                                                  "${AppConstants.unmatchWith.tr} ${controller.getConversationsDetailDataResponseModel!.otherUserName.toString()}",
                                              secondary: true,
                                              onCustomButtonTap: () {
                                                controller
                                                    .unMatchConversationAPI(
                                                      context: context,
                                                      conversationId: controller
                                                          .conversationId,
                                                    );
                                                Get.back();
                                              },
                                            ),
                                            SizedBox(height: 12),
                                            NehoCustomButton(
                                              buttonText:
                                                  "${controller.block.value ? AppConstants.unBlock.tr : AppConstants.block.tr} ${controller.getConversationsDetailDataResponseModel!.otherUserName.toString()}",
                                              secondary: true,
                                              onCustomButtonTap: () {
                                                Get.back();

                                                if (controller.block.value) {
                                                  if (controller
                                                          .getConversationsDetailDataResponseModel
                                                          ?.blockedByMe ==
                                                      true) {
                                                    controller.unBlockUserAPI(
                                                      context: context,
                                                      userId: controller
                                                          .getConversationsDetailDataResponseModel!
                                                          .otherUserId!,
                                                    );
                                                  } else {
                                                    Get.snackbar(
                                                      'Cannot Unblock',
                                                      'You did not block this user',
                                                      backgroundColor:
                                                          customColors.redColor,
                                                      colorText: Colors.white,
                                                    );
                                                  }
                                                } else {
                                                  controller.callBlockUserAPI(
                                                    context: context,
                                                    blockUserRequestModel: {
                                                      "reason":
                                                          "Inappropriate behavior",
                                                      "user_id": controller
                                                          .getConversationsDetailDataResponseModel!
                                                          .otherUserId,
                                                    },
                                                  );
                                                }
                                              },
                                            ),

                                            SizedBox(height: 12),
                                            NehoCustomButton(
                                              buttonText:
                                                  "${AppConstants.reportText.tr} ${controller.getConversationsDetailDataResponseModel!.otherUserName.toString()}",
                                              secondary: true,
                                              onCustomButtonTap: () {
                                                Get.back();
                                                ChatProfileBottomSheet.showNehoChatHomeGlassBottomSheet(
                                                  context: context,
                                                  height: 640,
                                                  title: "",

                                                  child: Column(
                                                    children: [
                                                      SizedBox(height: 464,
                                                        child: SingleChildScrollView(
                                                          physics: const BouncingScrollPhysics(),

                                                          child: Column(
                                                            children: [
                                                              SizedBox(height: 24,),
                                                                Container(height: 80,width: 80,decoration: BoxDecoration(borderRadius: BorderRadius.circular(12),image: DecorationImage(image: NetworkImage(controller
                                                                    .getConversationsDetailDataResponseModel!
                                                                    .otherUserPhotoUrl!))),),SizedBox(height: 16,),
                                                                CustomBaseTextWidget(
                                                                  title: "${AppConstants.reportText.tr} ${controller
                                                                      .getConversationsDetailDataResponseModel!
                                                                      .otherUserName!}",
                                                                  titleColor: customColors.onBoardTitleColor,
                                                                  fontFamily: FontConstant.archivoSemiBold,
                                                                  fontSize: 24,
                                                                ),SizedBox(height: 4,),
                                                                CustomBaseTextWidget(
                                                                  title: AppConstants.reportSubtitle.tr,
                                                                  titleColor: customColors.onBoardTitleColor,
                                                                  fontFamily: FontConstant.archivoRegular,titleTextAlign: TextAlign.center,
                                                                  fontSize: 16,
                                                                ),SizedBox(height: 16,),     Obx(() {
                                                                return NehoSelectableList(
                                                                  options: controller.reportsList,
                                                                  selectedList: controller
                                                                      .reportSelected
                                                                      .toList(),
                                                                  onSelect: (value) {
                                                                    controller.updateReport(
                                                                      value,
                                                                      context,
                                                                    );
                                                                  },
                                                                );
                                                              }), NehoCustomTextFormField(
                                                                textEditingController: controller.reportDes,
                                                                hintText: AppConstants.reportsTextHint.tr,
                                                                maxLine: 4,

                                                                focusNode: controller.reportNode,
                                                                hasFocus: controller.reportNode.hasFocus,
                                                                customValidator: (value) {
                                                                  return ValidatorConstant.validateName(value: value);
                                                                },
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),


                                                  SizedBox(height: 16,),
                                                      NehoCustomButton(color: customColors.redColor,buttonText: AppConstants.reportText.tr,titleColor: Colors.white, isPrimary: true,)
                                                    ],
                                                  ),
                                                );
                                              },
                                              titleColor: customColors.redColor,
                                            ),
                                            SizedBox(height: 12),
                                          ],
                                        ),
                                      );
                                    },

                                    imagePath: ImageConstants.chatMoreIcon,iconColor: Colors.black,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: MediaQuery.of(context).padding.top),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            NehoChatProfileRowTile(
                              title: AppConstants.notifications.tr,
                              subtitle:
                                  controller
                                          .getConversationsDetailDataResponseModel!
                                          .isMuted ==
                                      false
                                  ? "Show All":controller
                                          .getConversationsDetailDataResponseModel!
                                          .isMuted ==
                                      null
                                  ? "Muted":
                                  controller.formatNotificationDate(controller
                                        .getConversationsDetailDataResponseModel!
                                        .mutedUntil
                                        .toString()),

                              leadingIconColor: customColors.onBoardTitleColor,
                              leadingIcon: ImageConstants.chatNotificationIcon,
                              onTap: () {
                                ChatProfileBottomSheet.showNehoChatHomeGlassBottomSheet(
                                  context: context,
                                  height: 380,
                                  title: AppConstants.notifications.tr,

                                  child: Column(
                                    children: [

                                      Obx(() {
                                        return NehoSelectableList(
                                          options: controller.notificationsList,
                                          selectedList: controller
                                              .notificationSelected
                                              .toList(),
                                          onSelect: (value) {
                                            controller.updateNotification(
                                              value,
                                              context,
                                            );
                                          },
                                        );
                                      }).paddingSymmetric(vertical: 16),
                                    ],
                                  ),
                                );
                              },
                            ),

                            NehoChatProfileRowTile(
                              title:
                              AppConstants.disappearingMessages.tr,
                              subtitle:
                              ( controller.getConversationsDetailDataResponseModel!.disappearingMessagesDuration.toString()=="off")?AppConstants.disappearingMessagesOption1.tr:
                              ( controller.getConversationsDetailDataResponseModel!.disappearingMessagesDuration.toString()=="24_hours")?AppConstants.disappearingMessagesOption2.tr:
                              ( controller.getConversationsDetailDataResponseModel!.disappearingMessagesDuration.toString()=="7_days")?AppConstants.disappearingMessagesOption3.tr:
                              ( controller.getConversationsDetailDataResponseModel!.disappearingMessagesDuration.toString()=="30_days")?AppConstants.disappearingMessagesOption4.tr:
                              ( controller.getConversationsDetailDataResponseModel!.disappearingMessagesDuration.toString()=="90_days")?AppConstants.disappearingMessagesOption5.tr
                                  : AppConstants.disappearingMessagesOption1.tr,

                              leadingIconColor: customColors.onBoardTitleColor,
                              leadingIcon: ImageConstants.chatDisappearingIcon,
                              onTap: () {
                                ChatProfileBottomSheet.showNehoChatHomeGlassBottomSheet(
                                  context: context,
                                  height: 448,
                                  title: AppConstants.disappearingMessages.tr,

                                  child: Column(
                                    children: [
                                      Obx(() {
                                        return NehoSelectableList(
                                          options: controller
                                              .disappearingMessagesList,
                                          selectedList: controller
                                              .disappearingMessagesSelected
                                              .toList(),
                                          onSelect: (value) {
                                            controller
                                                .updateDisappearingMessages(
                                                  value,
                                                  context,
                                                );
                                          },
                                        );
                                      }).paddingSymmetric(vertical: 16),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        NehoCustomGlassContainer(
                          width: double.infinity,
                          height: 44,
                          glassPadding: const EdgeInsets.all(4),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              ChatDataTypeTabWidget(
                                index: 0,
                                onTabTap: () {
                                  controller.currentChatDataTypeTab.value = 0;
                                  controller.update();
                                },
                                selectedIndex:
                                    controller.currentChatDataTypeTab.value,
                                text: AppConstants.media.tr,
                              ),
                              SizedBox(width: 2),
                              ChatDataTypeTabWidget(
                                index: 1,
                                onTabTap: () {
                                  controller.currentChatDataTypeTab.value = 1;
                                  controller.update();
                                },
                                selectedIndex:
                                    controller.currentChatDataTypeTab.value,
                                text: AppConstants.docs.tr,
                              ),
                              SizedBox(width: 2),
                              ChatDataTypeTabWidget(
                                index: 2,
                                onTabTap: () {
                                  controller.currentChatDataTypeTab.value = 2;
                                  controller.update();
                                },
                                selectedIndex:
                                    controller.currentChatDataTypeTab.value,
                                text: AppConstants.links.tr,
                              ),
                            ],
                          ),
                        ),

                        controller.currentChatDataTypeTab.value == 0
                            ? (controller
                                      .getConversationsDetailDataResponseModel!
                                      .sharedMedia!
                                      .media!
                                      .isEmpty)
                                  ? buildEmptyState(
                                      context: context,
                                      customColors: customColors,
                                      icon: Icons.photo_library_outlined,
                                      title: 'No Media Yet',
                                      description:
                                          'Photos and videos you share\nwill appear here',
                                    )
                                  : GridView.builder(
                                      padding: EdgeInsets.only(top: 16),
                                      itemCount: controller
                                          .getConversationsDetailDataResponseModel!
                                          .sharedMedia!
                                          .media!
                                          .length,
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      gridDelegate:
                                          SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: 4,
                                            mainAxisSpacing: 2,
                                            crossAxisSpacing: 2,
                                            childAspectRatio: 0.66,
                                          ),
                                      itemBuilder: (context, index) {
                                        final media = controller
                                            .getConversationsDetailDataResponseModel!
                                            .sharedMedia!
                                            .media![index];
                                        return GestureDetector(
                                          onTap: () {
                                            final allImageUrls = controller
                                                .getConversationsDetailDataResponseModel!
                                                .sharedMedia!
                                                .media!
                                                .where(
                                                  (m) =>
                                                      m.messageType ==
                                                          'image' ||
                                                      m.fileType?.contains(
                                                            'jpg',
                                                          ) ==
                                                          true ||
                                                      m.fileType?.contains(
                                                            'png',
                                                          ) ==
                                                          true,
                                                )
                                                .map((m) => m.fileUrl ?? '')
                                                .where((url) => url.isNotEmpty)
                                                .toList();

                                            showFullImageViewer(
                                              context: context,
                                              allImages: allImageUrls,
                                              initialIndex: allImageUrls
                                                  .indexOf(media.fileUrl ?? ''),
                                              customColors: customColors,
                                            );
                                          },
                                          child: Container(
                                            clipBehavior: Clip.hardEdge,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),
                                            child: Stack(
                                              fit: StackFit.expand,
                                              children: [
                                                Image.network(
                                                  media.fileUrl ?? '',
                                                  fit: BoxFit.cover,
                                                  alignment:
                                                      Alignment.topCenter,
                                                  errorBuilder:
                                                      (
                                                        context,
                                                        error,
                                                        stackTrace,
                                                      ) {
                                                        return Icon(
                                                          Icons.broken_image,
                                                          color: Colors.grey,
                                                        );
                                                      },
                                                ),

                                                if (media.messageType ==
                                                        'file' &&
                                                    (media.fileType?.contains(
                                                              'mp4',
                                                            ) ==
                                                            true ||
                                                        media.fileType
                                                                ?.contains(
                                                                  'mov',
                                                                ) ==
                                                            true))
                                                  Center(
                                                    child: Container(
                                                      padding: EdgeInsets.all(
                                                        4,
                                                      ),
                                                      decoration: BoxDecoration(
                                                        color: Colors.black54,
                                                        shape: BoxShape.circle,
                                                      ),
                                                      child: Icon(
                                                        Icons.play_arrow,
                                                        color: Colors.white,
                                                        size: 20,
                                                      ),
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    )
                            : controller.currentChatDataTypeTab.value == 1
                            ? (controller
                                      .getConversationsDetailDataResponseModel!
                                      .sharedMedia!
                                      .docs!
                                      .isEmpty)
                                  ? buildEmptyState(
                                      context: context,
                                      customColors: customColors,
                                      icon: Icons.description_outlined,
                                      title: 'No Documents Yet',
                                      description:
                                          'Files and documents you share\nwill appear here',
                                    )
                                  : Column(
                                      children: List.generate(
                                        controller
                                            .getConversationsDetailDataResponseModel!
                                            .sharedMedia!
                                            .docs!
                                            .length,
                                        (index) {
                                          final doc = controller
                                              .getConversationsDetailDataResponseModel!
                                              .sharedMedia!
                                              .docs![index];
                                          return Container(
                                            decoration: BoxDecoration(
                                              color: customColors
                                                  .customTextFieldFilledColor,
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                            ),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Container(
                                                  height: 40,
                                                  width: 40,
                                                  clipBehavior: Clip.hardEdge,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8,
                                                        ),
                                                    color:
                                                        customColors.brandColor,
                                                  ),
                                                  child: Stack(
                                                    alignment: Alignment.center,
                                                    children: [
                                                      SvgPicture.asset(
                                                        ImageConstants
                                                            .chatDocsFileIcon,
                                                        colorFilter:
                                                            ColorFilter.mode(
                                                              getFileColor(
                                                                doc.fileType,
                                                                customColors,
                                                              ),
                                                              BlendMode.srcIn,
                                                            ),
                                                        width: 26,
                                                        height: 26,
                                                      ),

                                                      Positioned(
                                                        bottom: 14,
                                                        child: Container(
                                                          padding:
                                                              EdgeInsets.symmetric(
                                                                horizontal: 2,
                                                              ),
                                                          child: CustomBaseTextWidget(
                                                            title:
                                                                doc.fileType
                                                                    ?.toUpperCase() ??
                                                                'FILE',
                                                            fontSize: 6,
                                                            fontFamily: FontConstant
                                                                .archivoSemiBold,
                                                            titleColor:
                                                                customColors
                                                                    .toggleColor,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ).paddingOnly(right: 8),
                                                Expanded(
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      CustomBaseTextWidget(
                                                        title:
                                                            doc.fileName ??
                                                            "Unknown file",
                                                        fontSize: 14,
                                                        maxLine: 1,
                                                        fontFamily: FontConstant
                                                            .archivoMedium,
                                                        titleColor: customColors
                                                            .onBoardTitleColor,
                                                      ),
                                                      SizedBox(height: 4),
                                                      CustomBaseTextWidget(
                                                        title: formatDate(
                                                          doc.createdAt,
                                                        ),
                                                        fontSize: 10,
                                                        fontFamily: FontConstant
                                                            .archivoRegular,
                                                        titleColor: customColors
                                                            .onBoardTitleColor,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ).paddingSymmetric(vertical: 12, horizontal: 12),
                                          ).paddingOnly(bottom: 8);
                                        },
                                      ),
                                    ).paddingSymmetric(vertical: 16)
                            : (controller
                                  .getConversationsDetailDataResponseModel!
                                  .sharedMedia!
                                  .links!
                                  .isEmpty)
                            ? buildEmptyState(
                                context: context,
                                customColors: customColors,
                                icon: Icons.link_outlined,
                                title: 'No Links Yet',
                                description:
                                    'Web links you share\nwill appear here',
                              )
                            : Column(
                                children: List.generate(
                                  controller
                                      .getConversationsDetailDataResponseModel!
                                      .sharedMedia!
                                      .links!
                                      .length,
                                  (index) {
                                    final linkData = controller
                                        .getConversationsDetailDataResponseModel!
                                        .sharedMedia!
                                        .links![index];

                                    final url =
                                        linkData.urls != null &&
                                            linkData.urls!.isNotEmpty
                                        ? linkData.urls!.first
                                        : linkData.messageText ?? '';

                                    final displayName =
                                        UrlHelper.getDisplayName(url);
                                    final icon = UrlHelper.getIconForUrl(url);
                                    final iconColor = UrlHelper.getColorForUrl(
                                      url,
                                    );

                                    return GestureDetector(
                                      onTap: () async {
                                        final uri = Uri.parse(url);
                                        if (await canLaunchUrl(uri)) {
                                          await launchUrl(
                                            uri,
                                            mode:
                                                LaunchMode.externalApplication,
                                          );
                                        }
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: customColors
                                              .customTextFieldFilledColor,
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                        child:
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Container(
                                                  height: 48,
                                                  width: 48,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          12,
                                                        ),
                                                    color:
                                                        customColors.brandColor,

                                                    border: Border.all(
                                                      color: iconColor
                                                          .withValues(alpha: 3),
                                                      width: 1,
                                                    ),
                                                  ),
                                                  child: Icon(
                                                    icon,
                                                    color: iconColor,
                                                    size: 24,
                                                  ),
                                                ).paddingOnly(right: 12),

                                                // Text Content
                                                Expanded(
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      CustomBaseTextWidget(
                                                        title: displayName,
                                                        fontSize: 16,
                                                        maxLine: 1,
                                                        fontFamily: FontConstant
                                                            .archivoSemiBold,
                                                        titleColor: customColors
                                                            .onBoardTitleColor,
                                                      ),
                                                      const SizedBox(height: 2),

                                                      CustomBaseTextWidget(
                                                        title: url,
                                                        fontSize: 13,
                                                        maxLine: 1,
                                                        textOverflow:
                                                            TextOverflow
                                                                .ellipsis,
                                                        fontFamily: FontConstant
                                                            .archivoRegular,
                                                        titleColor: customColors
                                                            .onBoardDescColor,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ).paddingSymmetric(
                                              vertical: 14,
                                              horizontal: 14,
                                            ),
                                      ),
                                    ).paddingOnly(bottom: 12);
                                  },
                                ),
                              ).paddingSymmetric(vertical: 16),
                      ],
                    ).paddingSymmetric(horizontal: 16),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildEmptyState({
    required BuildContext context,
    required MyCustomColors customColors,
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: customColors.customTextFieldBorderColor?.withValues(
                  alpha: 0.3,
                ),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 50, color: customColors.onBoardDescColor),
            ),
            SizedBox(height: 24),
            CustomBaseTextWidget(
              title: title,
              fontSize: 20,
              fontFamily: FontConstant.archivoSemiBold,
              titleColor: customColors.onBoardTitleColor,
              titleTextAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            CustomBaseTextWidget(
              title: description,
              fontSize: 14,
              fontFamily: FontConstant.archivoRegular,
              titleColor: customColors.onBoardDescColor,
              titleTextAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

