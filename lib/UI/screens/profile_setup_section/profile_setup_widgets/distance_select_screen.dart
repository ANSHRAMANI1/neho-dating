import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_slider.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_main_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

class DistanceSelectScreen extends StatelessWidget {
  const DistanceSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileSetupMainController>(
      init: ProfileSetupMainController(authenticationAPIRepository: Get.find()),
      builder: (ProfileSetupMainController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomBaseTextWidget(
                        title: AppConstants.distanceTitleText.tr,
                        fontSize: 32,
                        fontFamily: FontConstant.archivoBold,
                        titleColor: customColors.onBoardTitleColor,
                        height: 1.25,
                      ),
                      CustomBaseTextWidget(
                        title: AppConstants.distanceDescText.tr,
                        fontSize: 18,
                        fontFamily: FontConstant.archivoRegular,
                        titleColor: customColors.onBoardDescColor,
                        height: 1.25,
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomBaseTextWidget(
                              title: AppConstants.distanceMatterText.tr,
                              titleColor: customColors.onBoardTitleColor,
                              fontSize: 16,
                              fontFamily: FontConstant.archivoMedium,
                            ),

                            CustomInkWell(
                              onTap: () {
                                controller.distanceToggle.value =
                                    !(controller.distanceToggle.value);
                                controller.update();
                              },
                              child: Container(
                                width: 48,
                                height: 24,
                                decoration: ShapeDecoration(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.all(
                                      Radius.circular(12.0),
                                    ),
                                  ),
                                  color: controller.distanceToggle.value
                                      ? customColors.onBoardTitleColor!
                                      : customColors
                                            .customTextFieldBorderColor!,
                                ),
                                padding: const EdgeInsets.all(2.0),
                                child: Align(
                                  alignment: controller.distanceToggle.value
                                      ? Alignment.centerRight
                                      : Alignment.centerLeft,
                                  child: Container(
                                    width: 20,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: customColors.toggleColor,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.85,
                        height: 120,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              left:
                                  (((MediaQuery.of(context).size.width * 0.85) *
                                          controller.sliderValue.value) /
                                      100) -
                                  28,
                              bottom: 70,
                              child: Column(
                                children: [
                                  Container(
                                    height: 28,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: customColors.onBoardTitleColor,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: CustomBaseTextWidget(
                                      title:
                                          "${controller.sliderValue.value.toInt()}km",
                                      titleColor: customColors.toggleColor,
                                      fontSize: 14,
                                      fontFamily: FontConstant.archivoRegular,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 2.0),
                                    child: SvgPicture.asset(
                                      ImageConstants.tooltipArrow,
                                      colorFilter: ColorFilter.mode(
                                        customColors.onBoardTitleColor!,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                trackHeight: 20,
                                thumbShape: RoundSliderThumbShape(
                                  enabledThumbRadius: 8,
                                ),
                                overlayShape: RoundSliderOverlayShape(
                                  overlayRadius: 0,
                                ),
                                thumbColor: Colors.white,

                                trackShape: GradientTrackShape(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xffF7A3FF),
                                      Color(0xffEB4CFF),
                                    ],
                                  ),
                                  backgroundColor: Color(
                                    0xfff9edff,
                                  ), // Inactive track
                                ),
                              ),
                              child: Slider(
                                min: 0,
                                max: 100,
                                value: controller.sliderValue.value,
                                onChanged: (v) {
                                  controller.sliderValue.value = v;
                                  controller.update();
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
