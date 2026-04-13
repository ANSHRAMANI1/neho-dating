import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/main_home_swipe_screen.dart';
import 'package:neho_app/UI/screens/redeem_points_section/custom_widgets/redeem_point_bar_row_widget.dart';
import 'package:neho_app/UI/screens/redeem_points_section/redeem_points_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/models/responses/admit_rewards_points_model.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';

class RedeemPointsScreen extends GetView<RedeemPointsController> {
  const RedeemPointsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RedeemPointsController>(
      init: RedeemPointsController(authenticationAPIRepository: Get.find()),
      builder: (RedeemPointsController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return Scaffold(
          backgroundColor: customColors.brandColor,
          body: Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  (Theme.of(context).brightness == Brightness.light
                      ? ImageConstants.noiseBgLight
                      : ImageConstants.noiseBgDark
                  ),
                ),
                fit: BoxFit.cover,
              ),
              color: customColors.brandColor,
              // color: Color(0XFFFEF3FF),
            ),
            child: Column(
              children: [
                Container(height: MediaQuery.of(context).padding.top),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: 72,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        NehoCustomGlassEffectButton(
                          onTap: () {
                            Get.back();
                          },
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: CustomBaseTextWidget(
                            title: AppConstants.redeemPoints.tr,
                            fontSize: 24,
                            titleColor: customColors.onBoardTitleColor,
                            fontFamily: FontConstant.archivoMedium,
                          ),
                        ),
                        SizedBox(width: 12),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: controller.noData.value
                      ? Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                ImageConstants.noNotificationsIcon,
                              ),
                              SizedBox(height: 8),
                              CustomBaseTextWidget(
                                title: AppConstants.noNotificationTitleText.tr,
                                fontSize: 24,
                                titleColor: customColors.onBoardTitleColor,
                                fontFamily: FontConstant.archivoSemiBold,
                              ),
                              SizedBox(height: 8),
                              CustomBaseTextWidget(
                                title: AppConstants.noNotificationDescText.tr,
                                fontSize: 16,
                                titleColor: customColors.onBoardDescColor,
                                fontFamily: FontConstant.archivoRegular,
                              ),
                            ],
                          ),
                        )
                      : controller.apiLoader.value
                      ? HomeShimmer()
                      : SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Column(
                            children: [
                              Column(
                                children: [
                                  SizedBox(
                                    height: 180,
                                    child: Stack(
                                      children: [
                                        Align(
                                          alignment: Alignment.topCenter,
                                          child: SizedBox(
                                            width: 158,
                                            height: 158,
                                            child: SvgPicture.asset(
                                              ImageConstants.bigStreakFireIcon,
                                            ),
                                          ),
                                        ),
                                        Align(
                                          alignment: Alignment.bottomCenter,
                                          child: Stack(
                                            children: [
                                              CustomBaseTextWidget(
                                                title:
                                                    (controller
                                                            .pointCount
                                                            .value)
                                                        .toString(),
                                                fontSize: 56,
                                                fontFamily:
                                                    FontConstant.archivoBold,
                                                foreground: Paint()
                                                  ..style = PaintingStyle.stroke
                                                  ..strokeWidth = 10
                                                  ..color = Colors.white,
                                              ),
                                              CustomBaseTextWidget(
                                                title:
                                                    (controller
                                                            .pointCount
                                                            .value)
                                                        .toString(),
                                                fontSize: 56,
                                                fontFamily:
                                                    FontConstant.archivoBold,
                                                titleColor:
                                                    customColors.purpuleColor,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  SizedBox(
                                    width: double.infinity,
                                    height: 60,
                                    child: Column(
                                      children: [
                                        CustomBaseTextWidget(
                                          title: AppConstants.pointsText.tr,
                                          titleColor: customColors.purpuleColor,
                                          fontSize: 32,
                                          fontFamily: FontConstant.archivoBold,
                                        ),
                                        CustomBaseTextWidget(
                                          title:
                                              "${controller.streakCount.value} ${AppConstants.daysStreakText.tr}",
                                          titleColor:
                                              customColors.onBoardTitleColor,
                                          fontSize: 14,
                                          fontFamily:
                                              FontConstant.archivoMedium,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 24),
                              SizedBox(
                                width: double.infinity,
                                height: 64,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: List<Widget>.generate(
                                    controller.initialWeekList.length,
                                    (index) {
                                      return Column(
                                        children: [
                                          SvgPicture.asset(
                                            controller.streakDayList.contains(
                                                  controller.initialWeekList
                                                      .elementAt(index),
                                                )
                                                ? ImageConstants
                                                      .enableStreakIcon
                                                : ImageConstants
                                                      .disableStreakIcon,
                                          ),
                                          SizedBox(height: 4),
                                          CustomBaseTextWidget(
                                            title: controller.initialWeekList
                                                .elementAt(index)
                                                .tr,
                                            fontSize: 10,
                                            fontFamily:
                                                FontConstant.archivoMedium,
                                            titleColor:
                                                controller.streakDayList
                                                    .contains(
                                                      controller.initialWeekList
                                                          .elementAt(index),
                                                    )
                                                ? Color(0XFFEF4444)
                                                : customColors
                                                      .onBoardTitleColor,
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ),
                              ),
                              SizedBox(height: 24),
                              Column(
                                children: List<Widget>.generate(
                                  controller.rewardDataList.length,
                                  (index) {
                                    RewardDataModel rewardDataModel =
                                        controller.rewardDataList[index];
                                    return RedeemPointBarRowWidget(
                                      pointCount: controller.pointCount.value,
                                      rewardDataModel: rewardDataModel,
                                      onRewardClaimTap: () {
                                        controller
                                            .showUnlockCompatibilityConfirmationBottomSheet(
                                              context: context,
                                              rewardDataModel: rewardDataModel,
                                            );
                                      },
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
