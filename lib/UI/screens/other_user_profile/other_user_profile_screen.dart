import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/common_shimmer.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/main_home_swipe_controller.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/widgets/cosmic_breakdown_list_widget.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/widgets/cosmic_compatibility_list_widget.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/widgets/cosmic_user_detail_widget.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/widgets/cosmic_user_swiper_widget.dart';
import 'package:neho_app/UI/screens/other_user_profile/other_user_bottom_button.dart';
import 'package:neho_app/UI/screens/other_user_profile/other_user_profile_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

class OtherUserProfileScreen extends GetView<OtherUserProfileController> {
  const OtherUserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OtherUserProfileController>(
      init: Get.find<OtherUserProfileController>(),
      builder: (OtherUserProfileController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;

        return Material(
          color: customColors.brandColor,
          child: Padding(
            padding: EdgeInsetsGeometry.only(top: MediaQuery.of(context).padding.top),
            child: Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                      Theme.of(context).brightness ==
                          Brightness.light
                          ? ImageConstants.lightHomeBg
                          : ImageConstants.darkHomeBg
                  ),
                  fit: BoxFit.cover,
                ),
                color: customColors.brandColor,
              ),
              child: controller.isLoad.value ? CommonProfileShimmer(): controller.matchedCosmicUserModel != null && controller.matchedCosmicUserModel!.value != null ?
              Stack(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width,
                    padding: const EdgeInsets.symmetric(
                      vertical: 16.0,
                    ),
                    child: CustomScrollView(
                      slivers: [
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Row(
                              children: [
                                NehoCustomGlassEffectButton(
                                    onTap: (){
                                      Get.back();
                                    }),
                                SizedBox(width: 12,),
                                CustomBaseTextWidget(
                                  title: controller.matchedCosmicUserModel!.value!.name,
                                  fontSize: 20,
                                  fontFamily: FontConstant.archivoBold,
                                  titleColor: customColors.onBoardTitleColor,
                                  height: 1.25,
                                ),
                              ],),
                          ),
                        ),
                        SliverToBoxAdapter(
                          child: CosmicUserSwiperWidget(
                              matchedUserModel: controller.matchedCosmicUserModel!.value!,
                            isOtherLikeSentProfile: !controller.showBottom.value,
                          ),
                        ),
                        SliverPersistentHeader(
                          pinned: true,
                          delegate: CustomTabBarOtherScreenDelegate(56.0),
                        ),
                        SliverToBoxAdapter(
                          child: LayoutBuilder(
                            builder: (_, __) {
                              switch (controller
                                  .currentCosmicIndex
                                  .value) {
                                case 0:
                                  return CosmicUserDetailWidget(
                                    matchedUserModel: controller.matchedCosmicUserModel!.value!
                                  );
                                case 1:
                                  return CosmicCompatibilityListWidget(
                                    matchedUserModel: controller.matchedCosmicUserModel!.value!
                                  );
                                case 2:
                                  return CosmicBreakdownListWidget(
                                    matchedUserModel: controller.matchedCosmicUserModel!.value!
                                  );
                                default:
                                  return Container();
                              }
                            },
                          ),
                        ),
                      ],
                      controller: controller.scrollCosmicController.value,
                    ),
                  ),
                  OtherUserBottomButton(
                    visibleBool:controller.feedStatus.value != 'you_like' && controller.feedStatus.value != 'mutual_match' && controller.feedStatus.value != 'you_dislike',
                    showCosmicCompliment:controller.feedStatus.value != 'likes_you',
                    onRejectButtonTap: () async {
                      controller.onLike(userId: '${controller.matchedCosmicUserModel?.value?.userId}', swipeType: 'left', context: context);
                    },
                    onAcceptButtonTap: () async {
                      controller.onLike(userId: '${controller.matchedCosmicUserModel?.value?.userId}', swipeType: 'right', context: context);
                    },
                    onCosmicButtonTap: () async {
                      if(controller.userProfileModel.value.boostCount != null && controller.userProfileModel.value.boostCount != 0){
                        controller.onLike(userId: '${controller.matchedCosmicUserModel?.value?.userId}', swipeType: 'cosmic_boost', context: context);
                        controller.userProfileModel.value.boostCount = controller.userProfileModel.value.boostCount! - 1;
                      }else{
                        Get.toNamed(RoutesConstants.cosmicBoostScreen,);
                      }
                    },
                    onComplimentButtonTap: () async {
                      final result = await Get.toNamed(
                        RoutesConstants.complimentScreen,
                        arguments: controller.matchedCosmicUserModel?.value,
                      );
                      if (result != null && result == "comment_added") {
                        MainHomeSwipeController mainHomeSwipeController = Get.put(MainHomeSwipeController(authenticationAPIRepository: controller.authenticationAPIRepository));
                        if (context.mounted) {
                          mainHomeSwipeController.showComplimentBottomSheet(
                            context: context,
                            name:controller.matchedCosmicUserModel?.value?.name ?? "",
                          );
                        }
                      }
                    },
                  ),
                ],
              ) : Container(),
            ),
          ),
        );
      },
    );
  }
}


class CustomTabBarOtherScreenDelegate extends SliverPersistentHeaderDelegate {
  final double height;

  CustomTabBarOtherScreenDelegate(this.height);

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
      BuildContext context,
      double shrinkOffset,
      bool overlapsContent,
      ) {
    // Use Material so TabBar gets proper background and elevation if desired

    return GetBuilder<OtherUserProfileController>(
      init: OtherUserProfileController(authenticationAPIRepository: Get.find()),
      builder: (OtherUserProfileController controller) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: NehoCustomGlassContainer(
            height: 56,
            glassPadding: const EdgeInsets.all(0),
            borderRadius: 16,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(4.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  cosmicTab(
                    context: context,
                    currentCosmicIndex: controller.currentCosmicIndex.value,
                    widgetIndex: 0,
                    title: "About",
                    onTabTap: () {
                      controller.currentCosmicIndex.value = 0;
                      controller.update();
                    },
                  ),
                  cosmicTab(
                    context: context,
                    currentCosmicIndex: controller.currentCosmicIndex.value,
                    widgetIndex: 1,
                    title: "Compatibility",
                    onTabTap: () {
                      controller.currentCosmicIndex.value = 1;
                      controller.update();
                    },
                  ),
                  cosmicTab(
                    context: context,
                    currentCosmicIndex: controller.currentCosmicIndex.value,
                    widgetIndex: 2,
                    title: "Cosmic",
                    onTabTap: () {
                      controller.currentCosmicIndex.value = 2;
                      controller.update();
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget cosmicTab({
    required BuildContext context,
    required int currentCosmicIndex,
    required int widgetIndex,
    required String title,
    required GestureTapCallback onTabTap,
  }) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return Expanded(
      child: CustomInkWell(
        onTap: onTabTap,
        child: Container(
          decoration: ShapeDecoration(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.all(Radius.circular(12)),
            ),
            color: currentCosmicIndex == widgetIndex
                ? customColors.onBoardTitleColor
                : Colors.transparent,
          ),
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Center(
            child: CustomBaseTextWidget(
              title: title,
              titleColor: currentCosmicIndex == widgetIndex
                  ? customColors.toggleColor
                  : customColors.onBoardTitleColor,
              fontSize: 14,
              fontFamily: FontConstant.archivoMedium,
            ),
          ),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant CustomTabBarOtherScreenDelegate oldDelegate) {
    return false;
  }
}
