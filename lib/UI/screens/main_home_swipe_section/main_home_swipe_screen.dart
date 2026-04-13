import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_swiper_src/enums.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/widgets/cosmic_breakdown_list_widget.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/widgets/cosmic_compatibility_list_widget.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/widgets/cosmic_user_detail_widget.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/widgets/cosmic_user_swiper_widget.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/widgets/general_user_detail_widget.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/widgets/general_user_swiper_widget.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/widgets/home_bottom_button_bar.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/widgets/home_no_data_widget.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/widgets/swipe_screen_app_bar.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/main_home_swipe_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:shimmer/shimmer.dart';

class MainHomeSwipeScreen extends GetView<MainHomeSwipeController> {
  const MainHomeSwipeScreen({super.key});



  @override
  Widget build(BuildContext context) {
    return GetBuilder<MainHomeSwipeController>(
      init: MainHomeSwipeController(authenticationAPIRepository: Get.find()),
      builder: (MainHomeSwipeController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                controller.astroBg.value
                    ? (Theme.of(context).brightness ==
                              Brightness.light
                          ? ImageConstants.lightHomeBg
                          : ImageConstants.darkHomeBg)
                    : (Theme.of(context).brightness ==
                              Brightness.light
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
              SwipeScreenAppBar(),
              controller.selectedIndex.value == 0
                  ? Expanded(
                      child: controller.noData.value
                          ? HomeNoDataWidget(
                              onRefreshButtonTap: () {
                                controller.noData.value = false;
                                controller.update();
                                controller.matchedUserModelList.clear();
                                controller.generalCurrentIndex.value = 0;
                                controller.loadProfileAndMatchedData(
                                  context: context,
                                  scoreType: "general",
                                );
                              },
                              onAdjustButtonTap: () async {
                                final result = await Get.toNamed(
                                  RoutesConstants.applyFilterScreen,
                                );

                                if (result != null) {
                                  if (result is String &&
                                      result == "filter_apply") {
                                    if (context.mounted) {
                                      controller.refreshData(context: context);
                                    }
                                  }
                                }
                              },
                            )
                          : controller.apiCallLoader.value
                          ? HomeShimmer()
                          : Stack(
                              children: [
                                Container(
                                  width: MediaQuery.of(context).size.width,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16.0,
                                  ),
                                  child: SingleChildScrollView(
                                    controller:
                                        controller.scrollController.value,
                                    child: Column(
                                      children: [
                                        GeneralUserSwiperWidget(
                                          matchedUserModel: controller
                                              .matchedUserModelList
                                              .elementAt(
                                                controller
                                                    .generalCurrentIndex
                                                    .value,
                                              ),
                                        ),
                                        GeneralUserDetailWidget(
                                          matchedUserModel: controller
                                              .matchedUserModelList
                                              .elementAt(
                                                controller
                                                    .generalCurrentIndex
                                                    .value,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                HomeBottomButtonBar(
                                  visibleBool: controller.showWidget.value,
                                  onRejectButtonTap: () async {
                                    await controller.scrollController.value
                                        .animateTo(
                                          0,
                                          duration: Duration(milliseconds: 500),
                                          curve: Curves.easeInOut,
                                        );
                                    controller.cardStackSwiperController.value
                                        .swipe(CardStackSwiperDirection.left);
                                  },
                                  onAcceptButtonTap: () async {
                                    await controller.scrollController.value
                                        .animateTo(
                                          0,
                                          duration: Duration(milliseconds: 500),
                                          curve: Curves.easeInOut,
                                        );
                                    controller.cardStackSwiperController.value
                                        .swipe(CardStackSwiperDirection.right);
                                  },
                                  onCosmicButtonTap: () async {
                                    if(controller.storedUserDataModel.boostCount != null && controller.storedUserDataModel.boostCount != 0){
                                      await controller.scrollController.value
                                          .animateTo(
                                        0,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.easeInOut,
                                      );
                                      controller.cardStackSwiperController.value
                                          .swipe(CardStackSwiperDirection.top);
                                      controller.storedUserDataModel.boostCount = controller.storedUserDataModel.boostCount! - 1;
                                      controller.update();
                                    }else{
                                      Get.toNamed(RoutesConstants.cosmicBoostScreen,);
                                    }

                                  },
                                  onComplimentButtonTap: () async {
                                   if(controller.storedUserDataModel.complimentCount != null && controller.storedUserDataModel.complimentCount != 0){

                                    final result = await Get.toNamed(
                                      RoutesConstants.complimentScreen,
                                      arguments: controller.matchedUserModelList
                                          .elementAt(
                                            controller
                                                .generalCurrentIndex
                                                .value,
                                          ),
                                    );
                                    if (result != null &&
                                        result == "comment_added") {
                                      if (context.mounted) {
                                        controller.showComplimentBottomSheet(
                                          context: context,
                                          name:
                                              "${controller.matchedUserModelList.elementAt(controller.generalCurrentIndex.value).name}",
                                        );
                                      }
                                    }
                                    controller.storedUserDataModel.complimentCount = controller.storedUserDataModel.complimentCount! - 1;
                                    controller.update();
                                   }else{
                                     Get.toNamed(RoutesConstants.complimentBoostScreen,);

                                   }
                                  },
                                ),
                              ],
                            ),
                    )
                  : Expanded(
                      child: controller.noCosmicData.value
                          ? HomeNoDataWidget(
                              onRefreshButtonTap: () {
                                controller.noCosmicData.value = false;
                                controller.update();
                                controller.matchedCosmicUserModelList.clear();
                                controller.cosmicCurrentIndex.value = 0;
                                controller.loadProfileAndMatchedData(
                                  context: context,
                                  scoreType: "cosmic",
                                );
                              },
                              onAdjustButtonTap: () async {
                                final result = await Get.toNamed(
                                  RoutesConstants.applyFilterScreen,
                                );

                                if (result != null) {
                                  if (result is String &&
                                      result == "filter_apply") {
                                    if (context.mounted) {
                                      controller.refreshData(context: context);
                                    }
                                  }
                                }
                              },
                            )
                          : controller.apiCosmicCallLoader.value
                          ? HomeShimmer()
                          : Stack(
                              children: [
                                Container(
                                  width: MediaQuery.of(context).size.width,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16.0,
                                  ),
                                  child: CustomScrollView(
                                    slivers: [
                                      SliverToBoxAdapter(
                                        child: CosmicUserSwiperWidget(
                                          matchedUserModel: controller
                                              .matchedCosmicUserModelList
                                              .elementAt(
                                                controller
                                                    .cosmicCurrentIndex
                                                    .value,
                                              ),
                                        ),
                                      ),
                                      SliverPersistentHeader(
                                        pinned: true,

                                        delegate: CustomTabBarDelegate(56.0),
                                      ),
                                      SliverToBoxAdapter(
                                        child: LayoutBuilder(
                                          builder: (_, __) {
                                            switch (controller
                                                .currentCosmicIndex
                                                .value) {
                                              case 0:
                                                return CosmicUserDetailWidget(
                                                  matchedUserModel: controller
                                                      .matchedCosmicUserModelList
                                                      .elementAt(
                                                        controller
                                                            .cosmicCurrentIndex
                                                            .value,
                                                      )
                                                );
                                              case 1:
                                                return CosmicCompatibilityListWidget(
                                                  matchedUserModel: controller
                                                      .matchedCosmicUserModelList
                                                      .elementAt(
                                                        controller
                                                            .cosmicCurrentIndex
                                                            .value,
                                                      )
                                                );
                                              case 2:
                                                return CosmicBreakdownListWidget(
                                                  matchedUserModel: controller
                                                      .matchedCosmicUserModelList
                                                      .elementAt(
                                                        controller
                                                            .cosmicCurrentIndex
                                                            .value,
                                                      )
                                                );
                                              default:
                                                return Container();
                                            }
                                          },
                                        ),
                                      ),
                                    ],
                                    controller:
                                        controller.scrollCosmicController.value,
                                  ),
                                ),
                                HomeBottomButtonBar(
                                  visibleBool:
                                      controller.showCosmicWidget.value,
                                  onRejectButtonTap: () async {
                                    await controller
                                        .scrollCosmicController
                                        .value
                                        .animateTo(
                                          0,
                                          duration: Duration(milliseconds: 500),
                                          curve: Curves.easeInOut,
                                        );
                                    controller
                                        .cardCosmicStackSwiperController
                                        .value
                                        .swipe(CardStackSwiperDirection.left);
                                  },
                                  onAcceptButtonTap: () async {
                                    await controller
                                        .scrollCosmicController
                                        .value
                                        .animateTo(
                                          0,
                                          duration: Duration(milliseconds: 500),
                                          curve: Curves.easeInOut,
                                        );
                                    controller
                                        .cardCosmicStackSwiperController
                                        .value
                                        .swipe(CardStackSwiperDirection.right);
                                  },
                                  onCosmicButtonTap: () async {
                                    await controller
                                        .scrollCosmicController
                                        .value
                                        .animateTo(
                                          0,
                                          duration: Duration(milliseconds: 500),
                                          curve: Curves.easeInOut,
                                        );
                                    controller
                                        .cardCosmicStackSwiperController
                                        .value
                                        .swipe(CardStackSwiperDirection.top);
                                  },
                                  onComplimentButtonTap: () async {
                                    final result = await Get.toNamed(
                                      RoutesConstants.complimentScreen,
                                      arguments: controller
                                          .matchedCosmicUserModelList
                                          .elementAt(
                                            controller.cosmicCurrentIndex.value,
                                          ),
                                    );
                                    if (result != null &&
                                        result == "comment_added") {
                                      if (context.mounted) {
                                        controller.showComplimentBottomSheet(
                                          context: context,
                                          name:
                                              "${controller.matchedCosmicUserModelList.elementAt(controller.cosmicCurrentIndex.value).name}",
                                        );
                                      }
                                    }
                                  },
                                ),
                              ],
                            ),
                    ),
            ],
          ),
        );
      },
    );
  }
}

class HomeShimmer extends StatelessWidget {
  const HomeShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return Shimmer.fromColors(
      baseColor: customColors.customTextFieldActiveFilledColor!,
      highlightColor: Colors.white.withValues(alpha: 0.1),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 400,
              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16.0)),
                ),
                color: customColors.warningColor!,
              ),
            ),
            SizedBox(height: 10),
            Container(
              width: MediaQuery.of(context).size.width * 0.48,
              height: 24,
              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(4.0)),
                ),
                color: customColors.warningColor!,
              ),
            ),
            SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 12,

              children: List.generate(
                10,
                (index) => Container(
                  width: MediaQuery.of(context).size.width * 0.28,
                  height: 24,
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(4.0)),
                    ),
                    color: customColors.warningColor!,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomTabBarDelegate extends SliverPersistentHeaderDelegate {
  final double height;

  CustomTabBarDelegate(this.height);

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

    return GetBuilder<MainHomeSwipeController>(
      init: MainHomeSwipeController(authenticationAPIRepository: Get.find()),
      builder: (MainHomeSwipeController controller) {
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
  bool shouldRebuild(covariant CustomTabBarDelegate oldDelegate) {
    return false;
  }
}
