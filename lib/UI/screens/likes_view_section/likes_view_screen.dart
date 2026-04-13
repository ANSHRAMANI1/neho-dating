import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_swiper_src/enums.dart';
import 'package:neho_app/UI/screens/likes_view_section/custom_widgets/has_premium_no_likes_you_widget.dart';
import 'package:neho_app/UI/screens/likes_view_section/custom_widgets/has_premium_no_you_likes_data_widget.dart';
import 'package:neho_app/UI/screens/likes_view_section/custom_widgets/like_get_profile_widget.dart';
import 'package:neho_app/UI/screens/likes_view_section/custom_widgets/like_get_tab_bar_widget.dart';
import 'package:neho_app/UI/screens/likes_view_section/custom_widgets/like_sent_profile_widget.dart';
import 'package:neho_app/UI/screens/likes_view_section/custom_widgets/like_sent_tab_bar_widget.dart';
import 'package:neho_app/UI/screens/likes_view_section/custom_widgets/likes_view_tab_widget.dart';
import 'package:neho_app/UI/screens/likes_view_section/custom_widgets/no_premium_no_data_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/likes_view_section/likes_view_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/models/responses/get_you_like_model.dart';
import 'package:shimmer/shimmer.dart';

class LikesViewScreen extends GetView<LikesViewController> {
  const LikesViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LikesViewController>(
      init: Get.find<LikesViewController>(),
      builder: (LikesViewController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return Scaffold(
          backgroundColor: customColors.brandColor,
          body: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  (Theme.of(context).brightness == Brightness.light
                      ? ImageConstants.noiseBgLight
                      : ImageConstants.noiseBgDark),
                ),
                fit: BoxFit.cover,
              ),
              color: customColors.brandColor,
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
                      CustomBaseTextWidget(
                        title: AppConstants.likesYouText.tr,
                        titleColor: customColors.onBoardTitleColor,
                        fontSize: 24,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: controller.likesMainLoader.value
                      ? SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Shimmer.fromColors(
                        baseColor: customColors.customTextFieldActiveFilledColor!,
                        highlightColor: Colors.white.withValues(alpha: 0.1),
                        child: Column(
                          children: [
                            Container(
                              width: double.infinity,
                              height: 44,
                              decoration: ShapeDecoration(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(16.0)),
                                ),
                                color: customColors.warningColor!,
                              ),
                            ),
                            SizedBox(height: 16,),
                            Container(
                              width: double.infinity,
                              height: 44,
                              decoration: ShapeDecoration(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(16.0)),
                                ),
                                color: customColors.warningColor!,
                              ),
                            ),
                            SizedBox(height: 8,),
                            GridView.builder(
                                padding: EdgeInsets.only(top: 16),
                                itemCount: 6,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 12,
                                  crossAxisSpacing: 12,
                                  childAspectRatio: 1,
                                ),
                                itemBuilder: (context, index){
                                  return Container(
                                    width: MediaQuery.of(context).size.width * 0.28,
                                    height: 180,
                                    decoration: ShapeDecoration(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8.0)),
                                      ),
                                      color: customColors.brandColor!,
                                    ),
                                  );
                                }),
                          ],
                        ),
                      ),
                    ),
                  )
                      : controller.noPremiumNoData.value
                      ? NoPremiumNoDataWidget()
                      : Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            children: [
                              NehoCustomGlassContainer(
                                width: double.infinity,
                                height: 44,
                                glassPadding: const EdgeInsets.all(4),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    LikesViewTabWidget(
                                      index: 0,
                                      onTabTap: () {
                                        controller.currentLikeTab.value = 0;
                                        controller.update();
                                      },
                                      selectedIndex:
                                          controller.currentLikeTab.value,
                                      text: AppConstants.likeYouText.tr,
                                    ),
                                    SizedBox(width: 2),
                                    LikesViewTabWidget(
                                      index: 1,
                                      onTabTap: () {
                                        controller.currentLikeTab.value = 1;
                                        controller.update();
                                      },
                                      selectedIndex:
                                          controller.currentLikeTab.value,
                                      text: AppConstants.likeSentText.tr,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 16),
                              Expanded(
                                child: Container(
                                  child: controller.currentLikeTab.value == 0
                                      ? (controller
                                                .noPremiumNoLikesYouData
                                                .value
                                            ? NoPremiumNoDataWidget()
                                            : controller
                                                  .hasPremiumNoLikesYouData
                                                  .value
                                            ? HasPremiumNoLikesYouWidget()
                                            : Column(
                                                children: [
                                                  LikeGetTabBarWidget(),
                                                  SizedBox(height: 16),
                                                  Expanded(
                                                    child: SingleChildScrollView(
                                                      child: Wrap(
                                                        runSpacing: 16,
                                                        spacing: 16,
                                                        alignment:
                                                            WrapAlignment.start,
                                                        children: List<Widget>.generate(
                                                          controller
                                                              .likesYouUserModelList
                                                              .length,
                                                          (index) {
                                                            LikeUserModel
                                                            likeUserModel =
                                                                controller
                                                                    .likesYouUserModelList[index];
                                                            return controller
                                                                        .likesYouUserModelList
                                                                        .length ==
                                                                    1
                                                                ? Align(
                                                                    alignment:
                                                                        Alignment
                                                                            .centerLeft,
                                                                    child: LikeGetProfileWidget(
                                                                      likeUserModel:
                                                                          likeUserModel,
                                                                      hasPremium: controller
                                                                          .hasPremium
                                                                          .value,
                                                                      onSwipe:
                                                                          (
                                                                            int
                                                                            previousIndex,
                                                                            int?
                                                                            currentIndex,
                                                                            CardStackSwiperDirection
                                                                            direction,
                                                                          ) {
                                                                            debugPrint(
                                                                              'The card $previousIndex was swiped to the ${direction.name}. Now the card $currentIndex is on top',
                                                                            );

                                                                            controller
                                                                                .callAPICallingOnSwipe(
                                                                                  context: context,
                                                                                  direction: direction.name,
                                                                                  userId: likeUserModel.userId!,
                                                                                )
                                                                                .then((
                                                                                  swipeUserResponseModel,
                                                                                ) {
                                                                                  if (swipeUserResponseModel !=
                                                                                      null) {
                                                                                    if ((swipeUserResponseModel.isMutualMatch !=
                                                                                                null &&
                                                                                            swipeUserResponseModel.isMutualMatch!) &&
                                                                                        (swipeUserResponseModel.matchedUser !=
                                                                                            null)) {
                                                                                      likeUserModel.cardStackSwiperController!.dispose();
                                                                                      controller.likesYouUserModelList
                                                                                          .elementAt(
                                                                                            index,
                                                                                          )
                                                                                          .cardStackSwiperController!
                                                                                          .dispose();
                                                                                      controller.likesYouUserModelList.removeAt(
                                                                                        index,
                                                                                      );
                                                                                      controller.hasPremiumNoLikesYouData.value = true;
                                                                                      log(
                                                                                        "likesYouUserModelList length : ${controller.likesYouUserModelList.map((element) => element.name).toList().toString()}",
                                                                                      );
                                                                                      controller.update();
                                                                                      Get.toNamed(
                                                                                        RoutesConstants.matchUserScreen,
                                                                                        arguments: swipeUserResponseModel.matchedUser,
                                                                                      );
                                                                                    } else {
                                                                                      likeUserModel.cardStackSwiperController!.dispose();
                                                                                      controller.likesYouUserModelList
                                                                                          .elementAt(
                                                                                            index,
                                                                                          )
                                                                                          .cardStackSwiperController!
                                                                                          .dispose();
                                                                                      controller.likesYouUserModelList.removeAt(
                                                                                        index,
                                                                                      );
                                                                                      controller.hasPremiumNoLikesYouData.value = true;
                                                                                      log(
                                                                                        "likesYouUserModelList length : ${controller.likesYouUserModelList.map((element) => element.name).toList().toString()}",
                                                                                      );
                                                                                      controller.update();
                                                                                    }
                                                                                  } else {
                                                                                    likeUserModel.cardStackSwiperController!.dispose();
                                                                                    controller.likesYouUserModelList
                                                                                        .elementAt(
                                                                                          index,
                                                                                        )
                                                                                        .cardStackSwiperController!
                                                                                        .dispose();
                                                                                    controller.likesYouUserModelList.removeAt(
                                                                                      index,
                                                                                    );
                                                                                    controller.hasPremiumNoLikesYouData.value = true;
                                                                                    log(
                                                                                      "likesYouUserModelList length : ${controller.likesYouUserModelList.map((element) => element.name).toList().toString()}",
                                                                                    );
                                                                                    controller.update();
                                                                                  }
                                                                                });

                                                                            return true;
                                                                          },
                                                                      currentIndex:
                                                                          index,
                                                                    ),
                                                                  )
                                                                : LikeGetProfileWidget(
                                                                    likeUserModel:likeUserModel,
                                                                    hasPremium: controller.hasPremium.value,
                                                                    onSwipe:
                                                                        (
                                                                          int
                                                                          previousIndex,
                                                                          int?
                                                                          currentIndex,
                                                                          CardStackSwiperDirection
                                                                          direction,
                                                                        ) {
                                                                          debugPrint(
                                                                            'The card $previousIndex was swiped to the ${direction.name}. Now the card $currentIndex is on top',
                                                                          );

                                                                          controller
                                                                              .callAPICallingOnSwipe(
                                                                                context: context,
                                                                                direction: direction.name,
                                                                                userId: likeUserModel.userId!,
                                                                              )
                                                                              .then((
                                                                                swipeUserResponseModel,
                                                                              ) {
                                                                                if (swipeUserResponseModel !=
                                                                                    null) {
                                                                                  if ((swipeUserResponseModel.isMutualMatch !=
                                                                                              null &&
                                                                                          swipeUserResponseModel.isMutualMatch!) &&
                                                                                      (swipeUserResponseModel.matchedUser !=
                                                                                          null)) {
                                                                                    likeUserModel.cardStackSwiperController!.dispose();
                                                                                    controller.likesYouUserModelList
                                                                                        .elementAt(
                                                                                          index,
                                                                                        )
                                                                                        .cardStackSwiperController!
                                                                                        .dispose();
                                                                                    controller.likesYouUserModelList.removeAt(
                                                                                      index,
                                                                                    );
                                                                                    log(
                                                                                      "likesYouUserModelList length : ${controller.likesYouUserModelList.map((element) => element.name).toList().toString()}",
                                                                                    );
                                                                                    controller.update();
                                                                                    Get.toNamed(
                                                                                      RoutesConstants.matchUserScreen,
                                                                                      arguments: swipeUserResponseModel.matchedUser,
                                                                                    );
                                                                                  } else {
                                                                                    likeUserModel.cardStackSwiperController!.dispose();
                                                                                    controller.likesYouUserModelList
                                                                                        .elementAt(
                                                                                          index,
                                                                                        )
                                                                                        .cardStackSwiperController!
                                                                                        .dispose();
                                                                                    controller.likesYouUserModelList.removeAt(
                                                                                      index,
                                                                                    );
                                                                                    log(
                                                                                      "likesYouUserModelList length : ${controller.likesYouUserModelList.map((element) => element.name).toList().toString()}",
                                                                                    );
                                                                                    controller.update();
                                                                                  }
                                                                                } else {
                                                                                  likeUserModel.cardStackSwiperController!.dispose();
                                                                                  controller.likesYouUserModelList
                                                                                      .elementAt(
                                                                                        index,
                                                                                      )
                                                                                      .cardStackSwiperController!
                                                                                      .dispose();
                                                                                  controller.likesYouUserModelList.removeAt(
                                                                                    index,
                                                                                  );
                                                                                  log(
                                                                                    "likesYouUserModelList length : ${controller.likesYouUserModelList.map((element) => element.name).toList().toString()}",
                                                                                  );
                                                                                  controller.update();
                                                                                }
                                                                              });

                                                                          return true;
                                                                        },
                                                                    currentIndex:
                                                                        index,
                                                                  );
                                                          },
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(height: 16),
                                                ],
                                              ))
                                      : (controller
                                                .noPremiumNoYouLikesData
                                                .value
                                            ? HasPremiumNoYouLikesDataWidget()
                                            : controller
                                                  .hasPremiumNoYouLikesData
                                                  .value
                                            ? HasPremiumNoYouLikesDataWidget()
                                            : Column(
                                                children: [
                                                  LikeSentTabBarWidget(),
                                                  SizedBox(height: 16),
                                                  Expanded(
                                                    child: SingleChildScrollView(
                                                      child: Wrap(
                                                        runSpacing: 16,
                                                        spacing: 16,
                                                        children: List<Widget>.generate(
                                                          controller
                                                              .originalYouLikeUserModelList
                                                              .length,
                                                          (index) {
                                                            LikeUserModel
                                                            likeUserModel =
                                                                controller
                                                                    .originalYouLikeUserModelList[index];
                                                            return controller
                                                                        .originalYouLikeUserModelList
                                                                        .length ==
                                                                    1
                                                                ? Align(
                                                                    alignment:
                                                                        Alignment
                                                                            .centerLeft,
                                                                    child: LikeSentProfileWidget(
                                                                      likeUserModel:
                                                                          likeUserModel,
                                                                    ),
                                                                  )
                                                                : LikeSentProfileWidget(
                                                                    likeUserModel:
                                                                        likeUserModel,
                                                                  );
                                                          },
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(height: 16),
                                                ],
                                              )),
                                ),
                              ),
                            ],
                          ),
                        ),
                ),
                SizedBox(height: 80),
              ],
            ),
          ),
        );
      },
    );
  }
}
