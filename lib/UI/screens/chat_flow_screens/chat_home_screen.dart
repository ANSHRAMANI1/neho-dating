import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/custom_slinky_view/slinky_view.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/screens/chat_flow_screens/chat_home_bottom_sheets.dart';
import 'package:neho_app/UI/screens/home_navigation_section/home_navigation_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_text_form_field.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:neho_app/infrastructure/shared/network/no_internet_view.dart';
import 'chat_home_screen_controller.dart';

class ChatHomeScreen extends GetView<ChatHomeScreenController> {
  const ChatHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChatHomeScreenController>(
      init: Get.find<ChatHomeScreenController>(),
      builder: (ChatHomeScreenController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;

        return controller.mutualMatchesLoader.value
            ? const Center(child: CircularProgressIndicator())
            : NoInternet(
                widget: Scaffold(
                  backgroundColor: customColors.brandColor,
                  body:
                      controller.emptyMassages.value &&
                          controller.emptyMatches.value
                      ? Container(
                          decoration: BoxDecoration(
                            color: customColors.brandColor,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          padding: const EdgeInsets.symmetric(
                            vertical: 24,
                            horizontal: 16,
                          ),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: MediaQuery.of(context).padding.top,
                              ),
                              CustomBaseTextWidget(
                                title: AppConstants.message.tr,
                                fontSize: 24,
                                fontFamily: FontConstant.archivoMedium,
                                titleColor: customColors.onBoardTitleColor,
                              ),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      height: 130,
                                      width: 130,
                                      child:
                                          SvgPicture.asset(
                                            ImageConstants.chatEmptyMatches,
                                          ).paddingSymmetric(
                                            horizontal: 8,
                                            vertical: 10,
                                          ),
                                    ),
                                    CustomBaseTextWidget(
                                      title: AppConstants.emptyMatchesTitle.tr,
                                      fontSize: 24,
                                      fontFamily: FontConstant.archivoSemiBold,
                                      titleColor:
                                          customColors.onBoardTitleColor,
                                      titleTextAlign: TextAlign.center,
                                    ).paddingSymmetric(horizontal: 30),
                                    SizedBox(height: 2),
                                    CustomBaseTextWidget(
                                      title: AppConstants.emptyMatchesDes.tr,
                                      fontSize: 16,
                                      fontFamily: FontConstant.archivoRegular,
                                      titleColor: customColors.onBoardDescColor,
                                      titleTextAlign: TextAlign.center,
                                    ).paddingSymmetric(horizontal: 9),
                                  ],
                                ),
                              ),

                              NehoCustomButton(
                                isPrimary: true,
                                buttonText: AppConstants.emptyMatchesButton.tr,
                                onCustomButtonTap: () {
                                  final homeNavigatorController =
                                      Get.find<HomeNavigationController>();
                                  homeNavigatorController
                                          .currentBottomIndex
                                          .value =
                                      2;
                                  homeNavigatorController.update();
                                },
                              ),
                              SizedBox(
                                height: MediaQuery.of(context).padding.bottom,
                              ),
                            ],
                          ),
                        )
                      : SlinkyView(
                          panelParameter: SlinkyPanelParameter(
                            contents: [
                              SliverFixedExtentList(
                                itemExtent:
                                    !controller.emptyMatches.value &&
                                        controller.emptyMassages.value
                                    ? controller.isAtMin.value
                                          ? MediaQuery.of(context).size.height *
                                                0.6
                                          : MediaQuery.of(context).size.height *
                                                0.9
                                    : MediaQuery.of(context).size.height * 0.9,
                                delegate: SliverChildListDelegate([
                                  !controller.emptyMatches.value &&
                                          controller.emptyMassages.value
                                      ? Container(
                                          decoration: BoxDecoration(
                                            color: customColors.brandColor,
                                          ),
                                          width: double.infinity,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              controller.isAtMax.value
                                                  ? SizedBox(
                                                      height: MediaQuery.of(
                                                        context,
                                                      ).padding.top,
                                                    )
                                                  : SizedBox(height: 24),
                                              CustomBaseTextWidget(
                                                title: AppConstants.message.tr,
                                                fontSize: 24,
                                                fontFamily:
                                                    FontConstant.archivoMedium,
                                                titleColor: customColors
                                                    .onBoardTitleColor,
                                              ),
                                              Expanded(
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    SizedBox(
                                                      height: 120,
                                                      width: 120,
                                                      child:
                                                          SvgPicture.asset(
                                                            ImageConstants
                                                                .chatEmptyMessages,
                                                          ).paddingSymmetric(
                                                            horizontal: 8,
                                                          ),
                                                    ),
                                                    CustomBaseTextWidget(
                                                      title: AppConstants
                                                          .emptyMassagesTitle
                                                          .tr,
                                                      fontSize: 24,
                                                      fontFamily: FontConstant
                                                          .archivoSemiBold,
                                                      titleColor: customColors
                                                          .onBoardTitleColor,
                                                      titleTextAlign:
                                                          TextAlign.center,
                                                    ),
                                                    SizedBox(height: 2),
                                                    CustomBaseTextWidget(
                                                      title: AppConstants
                                                          .emptyMassagesDes
                                                          .tr,
                                                      fontSize: 16,
                                                      fontFamily: FontConstant
                                                          .archivoRegular,
                                                      titleColor: customColors
                                                          .onBoardDescColor,
                                                      titleTextAlign:
                                                          TextAlign.center,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      : Container(
                                          decoration: BoxDecoration(
                                            color: customColors.brandColor,
                                          ),
                                          width: double.infinity,
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 24,
                                            horizontal: 16,
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              controller.isAtMax.value
                                                  ? SizedBox(
                                                      height: MediaQuery.of(
                                                        context,
                                                      ).padding.top,
                                                    )
                                                  : SizedBox(height: 16),
                                              CustomBaseTextWidget(
                                                title: AppConstants.message.tr,
                                                fontSize: 24,
                                                fontFamily:
                                                    FontConstant.archivoMedium,
                                                titleColor: customColors
                                                    .onBoardTitleColor,
                                              ),
                                              const SizedBox(height: 16),
                                              Expanded(
                                                child: NotificationListener<ScrollNotification>(
                                                  onNotification:
                                                      (
                                                        ScrollNotification
                                                        scrollInfo,
                                                      ) {
                                                        if (scrollInfo
                                                            is ScrollUpdateNotification) {
                                                          final currentScroll =
                                                              scrollInfo
                                                                  .metrics
                                                                  .pixels;
                                                          final maxScroll =
                                                              scrollInfo
                                                                  .metrics
                                                                  .maxScrollExtent;

                                                          log(
                                                            "📊 Scroll: ${currentScroll.toStringAsFixed(0)} / ${maxScroll.toStringAsFixed(0)}",
                                                          );

                                                          if (currentScroll >=
                                                              maxScroll - 50) {
                                                            if (!controller
                                                                    .isLoadingMore
                                                                    .value &&
                                                                controller
                                                                    .hasMoreConversations
                                                                    .value &&
                                                                controller
                                                                    .nextCursor
                                                                    .value
                                                                    .isNotEmpty) {
                                                              log(
                                                                "✅ Auto-loading more...",
                                                              );
                                                              controller
                                                                  .loadMoreConversations();
                                                            }
                                                          }
                                                        }
                                                        return false;
                                                      },
                                                  child: SingleChildScrollView(
                                                    controller: controller
                                                        .conversationsScrollController,
                                                    child: Column(
                                                      children: [
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                vertical: 8.0,
                                                              ),
                                                          child: Obx(
                                                            () => NehoCustomTextFormField(
                                                              textEditingController:
                                                                  controller
                                                                      .searchPersonController
                                                                      .value,
                                                              focusNode: controller
                                                                  .searchPersonFocusNode
                                                                  .value,
                                                              hasFocus: controller
                                                                  .searchPersonFocusNode
                                                                  .value
                                                                  .hasFocus,
                                                              textInputType:
                                                                  TextInputType
                                                                      .text,
                                                              textInputAction:
                                                                  TextInputAction
                                                                      .done,
                                                              hintText: AppConstants
                                                                  .searchPersonHintText
                                                                  .tr,
                                                              prefixIconPath:
                                                                  ImageConstants
                                                                      .searchIcon,
                                                              suffixIconPath:
                                                                  controller
                                                                      .searchPersonController
                                                                      .value
                                                                      .text
                                                                      .isNotEmpty
                                                                  ? ImageConstants
                                                                        .closeIcon
                                                                  : null,
                                                              suffixIconTap: () {
                                                                controller
                                                                    .searchPersonController
                                                                    .value
                                                                    .clear();
                                                                controller
                                                                    .update();
                                                              },
                                                            ),
                                                          ),
                                                        ),

                                                        Padding(
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                vertical: 8.0,
                                                              ),
                                                          child: Row(
                                                            children: [
                                                              buildTab(
                                                                context:
                                                                    context,
                                                                title:
                                                                    "${AppConstants.all.tr} (${controller.allListLength})",
                                                                index: 0,
                                                                isSelected:
                                                                    controller
                                                                        .selectedTab ==
                                                                    0,
                                                                onTap: () =>
                                                                    controller
                                                                        .selectTab(
                                                                          0,
                                                                        ),
                                                              ),
                                                              buildTab(
                                                                context:
                                                                    context,
                                                                title:
                                                                    AppConstants
                                                                        .unread
                                                                        .tr,
                                                                index: 1,
                                                                isSelected:
                                                                    controller
                                                                        .selectedTab ==
                                                                    1,
                                                                onTap: () =>
                                                                    controller
                                                                        .selectTab(
                                                                          1,
                                                                        ),
                                                              ),
                                                              buildTab(
                                                                context:
                                                                    context,
                                                                title:
                                                                    AppConstants
                                                                        .favorite
                                                                        .tr,
                                                                index: 2,
                                                                isSelected:
                                                                    controller
                                                                        .selectedTab ==
                                                                    2,
                                                                onTap: () =>
                                                                    controller
                                                                        .selectTab(
                                                                          2,
                                                                        ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        (controller.selectedTab ==
                                                                    1 &&
                                                                controller
                                                                    .searchedAndFilteredChatList
                                                                    .isEmpty &&
                                                                controller
                                                                    .searchPersonController
                                                                    .value
                                                                    .text
                                                                    .isEmpty)
                                                            ? buildEmptyUnreadState(
                                                                context,
                                                                customColors,
                                                              ).paddingSymmetric(
                                                                vertical: 80,
                                                              )
                                                            : (controller.selectedTab ==
                                                                      2 &&
                                                                  controller
                                                                      .searchedAndFilteredChatList
                                                                      .isEmpty &&
                                                                  controller
                                                                      .searchPersonController
                                                                      .value
                                                                      .text
                                                                      .isEmpty)
                                                            ? buildEmptyFavoriteState(
                                                                context,
                                                                customColors,
                                                              ).paddingSymmetric(
                                                                vertical: 80,
                                                              )
                                                            : Column(
                                                                children: [
                                                                  ...List<
                                                                    Widget
                                                                  >.generate(
                                                                    controller
                                                                        .searchedAndFilteredChatList
                                                                        .length,
                                                                    (index) {
                                                                      final item =
                                                                          controller
                                                                              .searchedAndFilteredChatList[index];
                                                                      final isSliding =
                                                                          controller
                                                                              .activeIndex
                                                                              .value ==
                                                                          index;
                                                                      log("isSliding : $isSliding");

                                                                      return Slidable(
                                                                        key: ValueKey(
                                                                          item.conversationId,
                                                                        ),
                                                                          groupTag: 'chats',

                                                                        endActionPane: ActionPane(
                                                                          extentRatio:
                                                                              0.4,
                                                                          motion:
                                                                              const ScrollMotion(),
                                                                      dragDismissible: false,
                                                                          children: [
                                                                            GestureDetector(
                                                                              onTap: () => ChatOptionsBottomSheet.show(
                                                                                context: context,
                                                                                controller: controller,
                                                                                item: item,
                                                                                index: index,
                                                                              ),
                                                                              child:
                                                                                  Container(
                                                                                    width: 48,
                                                                                    height: 48,
                                                                                    decoration: BoxDecoration(
                                                                                      color: customColors.onBoardTitleColor,
                                                                                      borderRadius: BorderRadius.circular(
                                                                                        16,
                                                                                      ),
                                                                                    ),
                                                                                    child:
                                                                                        SvgPicture.asset(
                                                                                          ImageConstants.moreSlidableIcon,
                                                                                          colorFilter: ColorFilter.mode(
                                                                                            customColors.toggleColor ??
                                                                                                Colors.purpleAccent,
                                                                                            BlendMode.srcIn,
                                                                                          ),
                                                                                        ).paddingAll(
                                                                                          14,
                                                                                        ),
                                                                                  ).paddingSymmetric(
                                                                                    vertical: 14,
                                                                                    horizontal: 8,
                                                                                  ),
                                                                            ),
                                                                            GestureDetector(
                                                                              onTap: () => controller.deleteChatById(
                                                                                item.conversationId,
                                                                                context,
                                                                              ),
                                                                              child:
                                                                                  Container(
                                                                                    width: 48,
                                                                                    height: 48,
                                                                                    decoration: BoxDecoration(
                                                                                      color: customColors.redColor,
                                                                                      borderRadius: BorderRadius.circular(
                                                                                        16,
                                                                                      ),
                                                                                    ),
                                                                                    child:
                                                                                        SvgPicture.asset(
                                                                                          ImageConstants.deleteSlidableIcon,
                                                                                        ).paddingAll(
                                                                                          14,
                                                                                        ),
                                                                                  ).paddingSymmetric(
                                                                                    vertical: 14,
                                                                                    horizontal: 8,
                                                                                  ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                        child: Builder(
                                                                          builder: (context) {
                                                                            return AnimatedBuilder(
                                                                                animation: Slidable.of(context)!.animation,
                                                                                builder: (context, child) {
                                                                                  final double ratio = Slidable.of(context)!.ratio;
                                                                                  // ratio 0 se 1 ke beech hoti hai. 0 matlab band, 1 matlab pura khula.
                                                                                  bool isVisible = ratio.abs() > 0.1;
                                                                                return InkWell(
                                                                                  onLongPress: () => ChatOptionsBottomSheet.show(
                                                                                    context:
                                                                                        context,
                                                                                    controller:
                                                                                        controller,
                                                                                    item:
                                                                                        item,
                                                                                    index:
                                                                                        index,
                                                                                  ),
                                                                                  onTap: () async {
                                                                                    controller.isReturningFromChat.value =
                                                                                        false;
                                                                                    Get.toNamed(
                                                                                      RoutesConstants.chatScreen,
                                                                                      arguments: {
                                                                                        "conversationId": item.conversationId,
                                                                                        "object": item,
                                                                                        "byChatHome": true,
                                                                                      },
                                                                                    );
                                                                                    controller.isReturningFromChat.value =
                                                                                        true;
                                                                                    await controller.smartReload();
                                                                                  },
                                                                                  child:
                                                                                      Container(
                                                                                        decoration: isVisible
                                                                                            ? BoxDecoration(
                                                                                                color: customColors.customTextFieldBorderColor,
                                                                                                borderRadius: BorderRadius.circular(
                                                                                                  16,
                                                                                                ),
                                                                                              )
                                                                                            : null,
                                                                                        child:
                                                                                            Row(
                                                                                              crossAxisAlignment: CrossAxisAlignment.end,
                                                                                              children: [
                                                                                                Container(
                                                                                                  height: 44,
                                                                                                  width: 44,
                                                                                                  clipBehavior: Clip.hardEdge,
                                                                                                  decoration: BoxDecoration(
                                                                                                    borderRadius: BorderRadius.circular(
                                                                                                      12,
                                                                                                    ),
                                                                                                  ),
                                                                                                  child: Image.network(
                                                                                                    item.otherUserPhotoUrl!,
                                                                                                    fit: BoxFit.cover,
                                                                                                  ),
                                                                                                ).paddingOnly(
                                                                                                  right: 16,
                                                                                                  top: isVisible
                                                                                                      ? 0
                                                                                                      : 16,
                                                                                                  bottom: isVisible
                                                                                                      ? 0
                                                                                                      : 16,
                                                                                                ),
                                                                                                Expanded(
                                                                                                  child: Column(
                                                                                                    children: [
                                                                                                      Row(
                                                                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                                        children: [
                                                                                                          Expanded(
                                                                                                            child: Column(
                                                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                              children: [
                                                                                                                Row(
                                                                                                                  children: [
                                                                                                                    CustomBaseTextWidget(
                                                                                                                      title: item.otherUserName,
                                                                                                                      maxLine: 1,
                                                                                                                      fontSize: 16,
                                                                                                                      textOverflow: TextOverflow.ellipsis,
                                                                                                                      fontFamily: FontConstant.archivoMedium,
                                                                                                                      titleColor: customColors.onBoardTitleColor,
                                                                                                                    ),
                                                                                                                    const SizedBox(
                                                                                                                      width: 4,
                                                                                                                    ),
                                                                                                                    if (item.otherUserIsVerified??false)
                                                                                                                      SvgPicture.asset(
                                                                                                                        ImageConstants.verifyPurpleIcon,
                                                                                                                      ),
                                                                                                                  ],
                                                                                                                ),
                                                                                                                CustomBaseTextWidget(
                                                                                                                  title: item.lastMessageText,
                                                                                                                  fontSize: 14,
                                                                                                                  maxLine: 1,
                                                                                                                  textOverflow: TextOverflow.ellipsis,
                                                                                                                  fontFamily: FontConstant.archivoRegular,
                                                                                                                  titleColor: customColors.onBoardDescColor,
                                                                                                                ),
                                                                                                              ],
                                                                                                            ),
                                                                                                          ),
                                                                                                          Column(
                                                                                                            crossAxisAlignment: CrossAxisAlignment.end,
                                                                                                            children: [
                                                                                                              CustomBaseTextWidget(
                                                                                                                title: ChatTimeFormatter.format(
                                                                                                                  item.lastMessageAt?.toString(),
                                                                                                                ),
                                                                                                                fontSize: 14,
                                                                                                                fontFamily: FontConstant.archivoRegular,
                                                                                                                titleColor: customColors.onBoardDescColor,
                                                                                                              ),
                                                                                                              Row(
                                                                                                                mainAxisAlignment: MainAxisAlignment.end,
                                                                                                                children: [
                                                                                                                  if (item.isMuted!)
                                                                                                                    SvgPicture.asset(
                                                                                                                      ImageConstants.chatMuteIcon,
                                                                                                                    ).paddingOnly(
                                                                                                                      right: 5,
                                                                                                                    ),
                                                                                                                  if (item.isPinned!)
                                                                                                                    SvgPicture.asset(
                                                                                                                      ImageConstants.chatPinIcon,
                                                                                                                    ).paddingOnly(
                                                                                                                      right: 5,
                                                                                                                    ),
                                                                                                                  if (item.unreadCount !=
                                                                                                                      0)
                                                                                                                    Container(
                                                                                                                      decoration: BoxDecoration(
                                                                                                                        color: customColors.onBoardTitleColor,
                                                                                                                        shape: BoxShape.circle,
                                                                                                                      ),
                                                                                                                      child:
                                                                                                                          CustomBaseTextWidget(
                                                                                                                            title: item.unreadCount.toString(),
                                                                                                                            fontSize: 10,
                                                                                                                            fontFamily: FontConstant.archivoSemiBold,
                                                                                                                            titleColor: customColors.toggleColor,
                                                                                                                          ).paddingAll(
                                                                                                                            7,
                                                                                                                          ),
                                                                                                                    )
                                                                                                                  else
                                                                                                                    const SizedBox(
                                                                                                                      height: 24,
                                                                                                                    ),
                                                                                                                ],
                                                                                                              ),
                                                                                                            ],
                                                                                                          ),
                                                                                                        ],
                                                                                                      ),
                                                                                                      if (!isVisible) const Divider(),
                                                                                                    ],
                                                                                                  ),
                                                                                                ),
                                                                                              ],
                                                                                            ).paddingSymmetric(
                                                                                              vertical: isVisible
                                                                                                  ? 14
                                                                                                  : 0,
                                                                                              horizontal: isVisible
                                                                                                  ? 16
                                                                                                  : 0,
                                                                                            ),
                                                                                      ).paddingSymmetric(
                                                                                        horizontal: isVisible
                                                                                            ? 8
                                                                                            : 0,
                                                                                      ),
                                                                                );
                                                                              }
                                                                            );
                                                                          }
                                                                        ),
                                                                      );
                                                                    },
                                                                  ),

                                                                  if (controller
                                                                          .searchedAndFilteredChatList
                                                                          .isEmpty &&
                                                                      controller
                                                                          .searchPersonController
                                                                          .value
                                                                          .text
                                                                          .isNotEmpty)
                                                                    Padding(
                                                                      padding:
                                                                          const EdgeInsets.all(
                                                                            40.0,
                                                                          ),
                                                                      child: Column(
                                                                        children: [
                                                                          Icon(
                                                                            Icons.search_off,
                                                                            size:
                                                                                64,
                                                                            color:
                                                                                customColors.onBoardDescColor,
                                                                          ),
                                                                          SizedBox(
                                                                            height:
                                                                                16,
                                                                          ),
                                                                          CustomBaseTextWidget(
                                                                            title:
                                                                                'No results found',
                                                                            fontSize:
                                                                                18,
                                                                            fontFamily:
                                                                                FontConstant.archivoMedium,
                                                                            titleColor:
                                                                                customColors.onBoardTitleColor,
                                                                          ),
                                                                          SizedBox(
                                                                            height:
                                                                                8,
                                                                          ),
                                                                          CustomBaseTextWidget(
                                                                            title:
                                                                                'Try searching with different keywords',
                                                                            fontSize:
                                                                                14,
                                                                            fontFamily:
                                                                                FontConstant.archivoRegular,
                                                                            titleColor:
                                                                                customColors.onBoardDescColor,
                                                                            titleTextAlign:
                                                                                TextAlign.center,
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  if (controller
                                                                      .isLoadingMore
                                                                      .value)
                                                                    const Padding(
                                                                      padding:
                                                                          EdgeInsets.all(
                                                                            16.0,
                                                                          ),
                                                                      child: Center(
                                                                        child:
                                                                            CircularProgressIndicator(),
                                                                      ),
                                                                    ),
                                                                ],
                                                              ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              /*SizedBox(
                                          height: MediaQuery.of(
                                            context,
                                          ).padding.bottom,
                                        ),*/
                                            ],
                                          ),
                                        ),
                                ]),
                              ),
                              SliverFillRemaining(
                                hasScrollBody: false,
                                fillOverscroll: true,
                                child: ColoredBox(
                                  color: customColors.toggleColor!,
                                ),
                              ),
                            ],
                            minSize: controller.emptyMatches.value
                                ? 0.9999
                                : 0.61,
                          ),
                          maskColor: customColors.brandColor!,
                          body: Container(
                            height: 290 + MediaQuery.of(context).padding.top,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                end: Alignment.topCenter,
                                begin: Alignment.bottomCenter,
                                colors: [
                                  customColors.purpuleColor!.withValues(
                                    alpha: 0.5,
                                  ),
                                  Colors.transparent,
                                ],
                              ),
                              color: customColors.loginUpperBgColor,
                            ),
                            child: Stack(
                              children: [
                                Column(
                                  children: [
                                    SizedBox(
                                      height: MediaQuery.of(
                                        context,
                                      ).padding.top,
                                    ),
                                    Image.asset(
                                      Theme.of(context).brightness ==
                                              Brightness.light
                                          ? ImageConstants.lightOnboardBg
                                          : ImageConstants.darkOnboardBg,
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      height: MediaQuery.of(
                                        context,
                                      ).padding.top,
                                    ),
                                    CustomBaseTextWidget(
                                      title: AppConstants.recentMatches.tr,
                                      fontSize: 32,
                                      fontFamily: FontConstant.archivoBold,
                                      titleColor:
                                          customColors.onBoardTitleColor,
                                      height: 1.25,
                                    ).paddingOnly(
                                      top: 24,
                                      right: 16,
                                      left: 16,
                                      bottom: 16,
                                    ),
                                    SizedBox(
                                      height: 120,
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        physics: const BouncingScrollPhysics(),
                                        child: Row(
                                          children: List.generate(
                                            controller
                                                    .getMutualMatchesDataResponseModel
                                                    ?.matches
                                                    ?.length ??
                                                0,
                                            (index) {
                                              return GestureDetector(
                                                onTap: () {
                                                  final item = controller
                                                      .getMutualMatchesDataResponseModel
                                                      ?.matches?[index];
                                                  Get.toNamed(
                                                    RoutesConstants
                                                        .chatDetailsScreen,
                                                    arguments: {
                                                      "userId":
                                                          item?.otherUserId,
                                                      "userUserName":
                                                          item?.otherUserName,
                                                      "userPhotoUrl": item
                                                          ?.otherUserPhotoUrl,
                                                      "userOpeningQes": item
                                                          ?.otherPreferredOpening,
                                                    },
                                                  );
                                                },
                                                child: Container(
                                                  height: 120,
                                                  alignment:
                                                      Alignment.bottomLeft,
                                                  width: 88,
                                                  margin: const EdgeInsets.only(
                                                    left: 8,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8,
                                                        ),
                                                    image: DecorationImage(
                                                      image: NetworkImage(
                                                        "${controller.getMutualMatchesDataResponseModel?.matches?[index].otherUserPhotoUrl}",
                                                      ),
                                                      fit: BoxFit.cover,
                                                      alignment:
                                                          Alignment.topCenter,
                                                    ),
                                                  ),
                                                  child: Container(
                                                    width: double.infinity,
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          vertical: 8.0,
                                                          horizontal: 4,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.vertical(
                                                            bottom:
                                                                Radius.circular(
                                                                  8,
                                                                ),
                                                          ),
                                                      gradient: LinearGradient(
                                                        colors: [
                                                          Colors.black
                                                              .withValues(
                                                                alpha: 0.5,
                                                              ),
                                                          Colors.transparent,
                                                        ],
                                                        begin: Alignment
                                                            .bottomCenter,
                                                        end:
                                                            Alignment.topCenter,
                                                      ),
                                                    ),
                                                    child: CustomBaseTextWidget(
                                                      title:
                                                          "${controller.getMutualMatchesDataResponseModel?.matches?[index].otherUserName}",
                                                      fontSize: 12,
                                                      fontFamily: FontConstant
                                                          .archivoRegular,
                                                      titleColor: customColors
                                                          .toggleColor,
                                                      maxLine: 1,
                                                      textOverflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          controller: controller.slinkyController.value,
                        ),
                ),
              );
      },
    );
  }

  Widget buildEmptyUnreadState(
    BuildContext context,
    MyCustomColors customColors,
  ) {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 120,
            width: 120,
            child: SvgPicture.asset(
              ImageConstants.chatEmptyMessages,
              colorFilter: ColorFilter.mode(
                customColors.customTextFieldActiveBorderColor ?? Colors.grey,
                BlendMode.srcIn,
              ),
            ),
          ),
          SizedBox(height: 24),
          CustomBaseTextWidget(
            title: "No Unread Messages",
            fontSize: 20,
            fontFamily: FontConstant.archivoSemiBold,
            titleColor: customColors.onBoardTitleColor,
            titleTextAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          CustomBaseTextWidget(
            title:
                "You're all caught up! 🎉\nAll your messages have been read.",
            fontSize: 14,
            fontFamily: FontConstant.archivoRegular,
            titleColor: customColors.onBoardDescColor,
            titleTextAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget buildEmptyFavoriteState(
    BuildContext context,
    MyCustomColors customColors,
  ) {
    return Padding(
      padding: const EdgeInsets.all(40.0),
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
            child: Icon(
              Icons.star_outline,
              size: 50,
              color: customColors.customTextFieldActiveBorderColor,
            ),
          ),
          SizedBox(height: 24),
          CustomBaseTextWidget(
            title: "No Favorites Yet",
            fontSize: 20,
            fontFamily: FontConstant.archivoSemiBold,
            titleColor: customColors.onBoardTitleColor,
            titleTextAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          CustomBaseTextWidget(
            title:
                "Mark important conversations as favorites\nto find them quickly here.",
            fontSize: 14,
            fontFamily: FontConstant.archivoRegular,
            titleColor: customColors.onBoardDescColor,
            titleTextAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget buildTab({
    required BuildContext context,
    required String title,
    required int index,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            width: 1.5,
            color: isSelected
                ? customColors.onBoardTitleColor ?? Colors.black
                : customColors.customTextFieldBorderColor ?? Colors.grey,
          ),
          color: isSelected
              ? customColors.onBoardTitleColor
              : customColors.toggleColor,
        ),
        child: CustomBaseTextWidget(
          title: title,
          fontSize: 14,
          fontFamily: FontConstant.archivoMedium,
          titleColor: isSelected
              ? customColors.toggleColor
              : customColors.onBoardTitleColor,
        ).paddingSymmetric(vertical: 8, horizontal: 16),
      ).paddingOnly(right: 8),
    );
  }
}
