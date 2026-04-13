import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/widgets/animated_circular_progress_circle.dart';
import 'package:neho_app/UI/screens/profile_screen_dir/profile_screen_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';

import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import '../../../../infrastructure/commons/constants/app_routes.dart';
import '../../../../infrastructure/commons/constants/font_constant.dart';
import '../../../commons/text_widgets/base/custom_base_text_widget.dart';
import 'profile_strength_inner_flow_screens__controller.dart';

class ProfileStrengthInnerFlowScreen
    extends GetView<ProfileStrengthInnerFLowScreensController> {
  const ProfileStrengthInnerFlowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileStrengthInnerFLowScreensController>(
      init: ProfileStrengthInnerFLowScreensController(authenticationAPIRepository: Get.find()),
      builder: (controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            FocusScopeNode currentFocus = FocusScope.of(context);
            if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
              FocusManager.instance.primaryFocus?.unfocus();
            }
          },
          child: Material(
            color: customColors.brandColor,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: MediaQuery.of(context).padding.top),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: 72,
                  // padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      NehoCustomGlassEffectButton(onTap: () => Get.back(result: true)),
                      SizedBox(width: 12),
                    ],
                  ),
                ),
                Center(
                  child: Column(
                    children: [
                      SizedBox(height: 12),
                      AnimatedCircularProgressCircle(
                        percent:
                            (controller
                                        .userProfileModel
                                        .value
                                        .howMuchProfileCompleted ??
                                    0)
                                .toDouble(),
                        inactiveColor: customColors.customTextFieldBorderColor!,
                        activeColor: getColorPercentWise(
                          percentage:
                              (controller
                                  .userProfileModel
                                  .value
                                  .howMuchProfileCompleted ??
                              0),
                          context: context,
                        ),
                        centerWidget: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomBaseTextWidget(
                              title:
                                  "${(controller.userProfileModel.value.howMuchProfileCompleted ?? 0)}%",
                              fontSize: 16,
                              fontFamily: FontConstant.archivoBold,
                              titleColor: customColors.onBoardTitleColor,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 12),
                      CustomBaseTextWidget(
                        title: AppConstants.profileStrength.tr,
                        fontSize: 32,
                        fontFamily: FontConstant.archivoBold,
                        titleColor: customColors.onBoardTitleColor,
                      ),
                      SizedBox(height: 8),
                      SizedBox(
                        width: 330,
                        child: CustomBaseTextWidget(
                          title: AppConstants.profileStrengthDescription.tr,
                          titleTextAlign: TextAlign.center,
                          fontSize: 18,
                          fontFamily: FontConstant.archivoRegular,
                          titleColor: customColors.onBoardDescColor,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 24),

               controller.dataLoader.value
                    ? Center(heightFactor: 10,
                        child: CircularProgressIndicator(
                          color: customColors.purpuleColor,
                        ),
                      )
                    : Expanded(
                        child: SingleChildScrollView(
                          child: Wrap(
                            runSpacing: 16,
                            children: [
                              Visibility(
                                visible:(controller.userProfileModel.value.bio ?? '').isEmpty,
                                child: GestureDetector(
                                  onTap: () => controller.navigateAndRefresh(
                                    route: RoutesConstants.bioInnerFlowScreen,
                                    controller: controller,
                                    context: context,
                                  ),
                                  child: commonContainer(
                                    context: context,
                                    title:
                                        AppConstants.profileStrengthBioTitle.tr,
                                    subtitle: AppConstants
                                        .profileStrengthBioSubtitle
                                        .tr,
                                    imagePath: ImageConstants.bioHeartIcon,
                                  ),
                                ),
                              ),

                              Visibility(
                                visible: (controller.userProfileModel.value.lifestyle?.drinking ?? '').isEmpty,
                                child: GestureDetector(
                                  onTap: () => controller.navigateAndRefresh(
                                    route: RoutesConstants.drinkingInnerFlowScreen,
                                    controller: controller,
                                    context: context,
                                  ),
                                  child: commonContainer(
                                    context: context,
                                    title: AppConstants
                                        .profileStrengthDrinkingTitle
                                        .tr,
                                    subtitle: AppConstants
                                        .profileStrengthDrinkingSubtitle
                                        .tr,
                                    imagePath: ImageConstants.drinkingHeartIcon,
                                  ),
                                ),
                              ),

                              Visibility(
                                visible: (controller.userProfileModel.value.education?.collegeName ?? '').isEmpty,
                                child: GestureDetector(
                                  onTap: () => controller.navigateAndRefresh(
                                    route: RoutesConstants.educationInnerFlowScreen,
                                    controller: controller,
                                    context: context,
                                  ),
                                  child: commonContainer(
                                    context: context,
                                    title: AppConstants
                                        .profileStrengthEducationTitle
                                        .tr,
                                    subtitle: AppConstants
                                        .profileStrengthEducationSubtitle
                                        .tr,
                                    imagePath: ImageConstants.educationHeartIcon,
                                  ),
                                ),
                              ),

                              Visibility(
                                visible: (controller.userProfileModel.value.lifestyle?.workout ?? '').isEmpty,
                                child: GestureDetector(
                                  onTap: () => controller.navigateAndRefresh(
                                    route: RoutesConstants.exerciseInnerFlowScreen,
                                    controller: controller,
                                    context: context,
                                  ),
                                  child: commonContainer(
                                    context: context,
                                    title: AppConstants
                                        .profileStrengthExerciseTitle
                                        .tr,
                                    subtitle: AppConstants
                                        .profileStrengthExerciseSubtitle
                                        .tr,
                                    imagePath: ImageConstants.execiseHeartIcon,
                                  ),
                                ),
                              ),

                              Visibility(
                                visible: (controller.userProfileModel.value.gender ?? '').isEmpty,
                                child: GestureDetector(
                                  onTap: () => controller.navigateAndRefresh(
                                    route: RoutesConstants.genderInnerFlowScreen,
                                    controller: controller,
                                    context: context,
                                  ),
                                  child: commonContainer(
                                    context: context,
                                    title: AppConstants
                                        .profileStrengthGenderTitle
                                        .tr,
                                    subtitle: AppConstants
                                        .profileStrengthGenderSubtitle
                                        .tr,
                                    imagePath: ImageConstants.genderHeartIcon,
                                  ),
                                ),
                              ),

                              Visibility(
                                visible: (controller.userProfileModel.value.family?.haveKids ?? '').isEmpty,
                                child: GestureDetector(
                                  onTap: () =>controller.navigateAndRefresh(
                                    route: RoutesConstants.haveKidsInnerFlowScreen,
                                    controller: controller,
                                    context: context,
                                  ),
                                  child: commonContainer(
                                    context: context,
                                    title: AppConstants
                                        .profileStrengthHaveKidsTitle
                                        .tr,
                                    subtitle: AppConstants
                                        .profileStrengthHaveKidsSubtitle
                                        .tr,
                                    imagePath: ImageConstants.haveKidsHeartIcon,
                                  ),
                                ),
                              ),

                              Visibility(
                                visible: (controller.userProfileModel.value.height ?? '').isEmpty,
                                child: GestureDetector(
                                  onTap: () => controller.navigateAndRefresh(
                                    route: RoutesConstants.heightInnerFlowScreen,
                                    controller: controller,
                                    context: context,
                                  ),
                                  child: commonContainer(
                                    context: context,
                                    title: AppConstants
                                        .profileStrengthHeightTitle
                                        .tr,
                                    subtitle: AppConstants
                                        .profileStrengthHeightSubtitle
                                        .tr,
                                    imagePath: ImageConstants.heightHeartIcon,
                                  ),
                                ),
                              ),

                              Visibility(
                                visible: (controller.userProfileModel.value.family?.wantKids ?? '').isEmpty,
                                child: GestureDetector(
                                  onTap: () => controller.navigateAndRefresh(
                                    route: RoutesConstants.kidsInnerFlowScreen,
                                    controller: controller,
                                    context: context,
                                  ),
                                  child: commonContainer(
                                    context: context,
                                    title:
                                        AppConstants.profileStrengthKidsTitle.tr,
                                    subtitle: AppConstants
                                        .profileStrengthKidsSubtitle
                                        .tr,
                                    imagePath: ImageConstants.kidsHeartIcon,
                                  ),
                                ),
                              ),

                              Visibility(
                                visible: (controller.userProfileModel.value.currentLocation?.location ?? '').isEmpty,
                                child: GestureDetector(
                                  onTap: () => controller.navigateAndRefresh(
                                    route: RoutesConstants.locationInnerFlowScreen,
                                    controller: controller,
                                    context: context,
                                  ),
                                  child: commonContainer(
                                    context: context,
                                    title: AppConstants
                                        .profileStrengthLocationTitle
                                        .tr,
                                    subtitle: AppConstants
                                        .profileStrengthLocationSubtitle
                                        .tr,
                                    imagePath: ImageConstants.locationHeartIcon,
                                  ),
                                ),
                              ),

                              Visibility(
                                visible: (controller.userProfileModel.value.relationshipGoal ?? []).isEmpty,
                                child: GestureDetector(
                                  onTap: () => controller.navigateAndRefresh(
                                    route: RoutesConstants.lookingForInnerFlowScreen,
                                    controller: controller,
                                    context: context,
                                  ),
                                  child: commonContainer(
                                    context: context,
                                    title: AppConstants
                                        .profileStrengthLookingTitle
                                        .tr,
                                    subtitle: AppConstants
                                        .profileStrengthLookingSubtitle
                                        .tr,
                                    imagePath: ImageConstants.lookingHeartIcon,
                                  ),
                                ),
                              ),

                              Visibility(
                                visible: (controller.userProfileModel.value.religion ?? '').isEmpty,
                                child: GestureDetector(
                                  onTap: () => controller.navigateAndRefresh(
                                    route: RoutesConstants.religionInnerFlowScreen,
                                    controller: controller,
                                    context: context,
                                  ),
                                  child: commonContainer(
                                    context: context,
                                    title: AppConstants
                                        .profileStrengthReligionTitle
                                        .tr,
                                    subtitle: AppConstants
                                        .profileStrengthReligionSubtitle
                                        .tr,
                                    imagePath: ImageConstants.religionHeartIcon,
                                  ),
                                ),
                              ),

                              Visibility(
                                visible: (controller.userProfileModel.value.lifestyle?.smoking ?? '').isEmpty,
                                child: GestureDetector(
                                  onTap: () => controller.navigateAndRefresh(
                                    route: RoutesConstants.smokingInnerFlowScreen,
                                    controller: controller,
                                    context: context,
                                  ),
                                  child: commonContainer(
                                    context: context,
                                    title: AppConstants
                                        .profileStrengthSmokingTitle
                                        .tr,
                                    subtitle: AppConstants
                                        .profileStrengthSmokingSubtitle
                                        .tr,
                                    imagePath: ImageConstants.smokingHeartIcon,
                                  ),
                                ),
                              ),

                              Visibility(
                                visible: (controller.userProfileModel.value.lifestyle?.starSign ?? '').isEmpty,
                                child: GestureDetector(
                                  onTap: () => controller.navigateAndRefresh(
                                    route: RoutesConstants.starSignInnerFlowScreen,
                                    controller: controller,
                                    context: context,
                                  ),
                                  child: commonContainer(
                                    context: context,
                                    title: AppConstants
                                        .profileStrengthStarSignTitle
                                        .tr,
                                    subtitle: AppConstants
                                        .profileStrengthStarSignSubtitle
                                        .tr,
                                    imagePath: ImageConstants.starSignHeartIcon,
                                  ),
                                ),
                              ),

                              Visibility(
                                visible: controller.userProfileModel.value.isVerified != true,
                                child: GestureDetector(
                                  onTap: () async {
                                    Get.back(result: true);
                                    final proController=Get.find<ProfileScreenController>();
                                    await proController.pickProfile(context: context);
                                  },
                                  child: commonContainer(
                                    context: context,
                                    title: AppConstants
                                        .profileStrengthVerifyTitle
                                        .tr,
                                    subtitle: AppConstants
                                        .profileStrengthVerifySubtitle
                                        .tr,
                                    imagePath: ImageConstants.verifyHeartIcon,
                                  ),
                                ),
                              ),

                              Visibility(
                                visible: (controller.userProfileModel.value.work?.workRole ?? '').isEmpty,
                                child: GestureDetector(
                                  onTap: () => controller.navigateAndRefresh(
                                    route: RoutesConstants.workInnerFlowScreen,
                                    controller: controller,
                                    context: context,
                                  ),
                                  child: commonContainer(
                                    context: context,
                                    title:
                                        AppConstants.profileStrengthWorkTitle.tr,
                                    subtitle: AppConstants
                                        .profileStrengthWorkSubtitle
                                        .tr,
                                    imagePath: ImageConstants.workHeartIcon,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
              ],
            ).paddingSymmetric(horizontal: 16),
          ),
        );
      },
    );
  }

  Color getColorPercentWise({
    required int percentage,
    required BuildContext context,
  }) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    if (percentage <= 33) {
      return customColors.errorColor!;
    } else if (percentage > 33 && percentage < 66) {
      return customColors.warningColor!;
    } else if (percentage >= 66) {
      return customColors.successColor!;
    } else {
      return Colors.transparent;
    }
  }
}

Widget commonContainer({
  required String title,
  required String subtitle,
  required String imagePath,
  required BuildContext context,
}) {
  final customColors = Theme.of(context).extension<MyCustomColors>()!;
final width=(MediaQuery.sizeOf(context).width/2)-32;
  return Container(
    width: width,
    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 16),
    decoration: BoxDecoration(
      color: customColors.customTextFieldFilledColor ?? Colors.white24,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 60,
          width: 60,
          child: SvgPicture.asset(imagePath).paddingAll(8),
        ),
        SizedBox(height: 8),
        SizedBox(
          width: 130,
          child: CustomBaseTextWidget(
            titleTextAlign: TextAlign.center,
            title: title,
            fontSize: 18,
            fontFamily: FontConstant.archivoSemiBold,
            titleColor: customColors.onBoardTitleColor,
          ),
        ),

        SizedBox(
          width: 130,
          child: CustomBaseTextWidget(
            titleTextAlign: TextAlign.center,
            title: subtitle,
            fontSize: 14,
            maxLine: 2,
            fontFamily: FontConstant.archivoRegular,
            titleColor: customColors.onBoardDescColor,
          ),
        ),
      ],
    ),
  ).paddingSymmetric(horizontal: 8);
}

class DashedCircularProgress extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final Color progressColor;
  final Color backgroundColor;
  final double strokeWidth;

  const DashedCircularProgress({
    super.key,
    required this.progress,
    required this.progressColor,
    required this.backgroundColor,
    this.strokeWidth = 10,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedCircularPainter(
        progress: progress,
        progressColor: progressColor,
        backgroundColor: backgroundColor,
        strokeWidth: strokeWidth,
      ),
      child: const SizedBox(width: 72, height: 72),
    );
  }
}

class _DashedCircularPainter extends CustomPainter {
  final double progress;
  final Color progressColor;
  final Color backgroundColor;
  final double strokeWidth;

  _DashedCircularPainter({
    required this.progress,
    required this.progressColor,
    required this.backgroundColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.width / 2) - strokeWidth / 2;

    const dashLength = 2.0;
    const gapLength = 2.0;

    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    // Draw background dashed circle
    _drawDashedCircle(
      canvas,
      center,
      radius,
      backgroundPaint,
      dashLength,
      gapLength,
      1.0,
    );

    // Draw progress dashed circle
    _drawDashedCircle(
      canvas,
      center,
      radius,
      progressPaint,
      dashLength,
      gapLength,
      progress,
    );
  }

  void _drawDashedCircle(
    Canvas canvas,
    Offset center,
    double radius,
    Paint paint,
    double dash,
    double gap,
    double percent,
  ) {
    final circumference = 2 * 3.141592 * radius;
    final dashCount = (circumference / (dash + gap)).floor();

    for (int i = 0; i < dashCount * percent; i++) {
      // final startAngle = (i * (dash + gap)) / radius;
      final startAngle = ((i * (dash + gap)) / radius) - (3.141592 / 2);

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        dash / radius,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
