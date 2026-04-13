import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/cosmic_compatibility_manual_section/cosmic_compatibility_manual_controller.dart';
import 'package:neho_app/UI/screens/cosmic_compatibility_manual_section/custom_widgets/compare_profile_widget.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/widgets/animated_circular_progress_circle.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/models/responses/partner_compatibility_response_model.dart';
import 'package:share_plus/share_plus.dart';

class CosmicCompatibilityManualScreen
    extends GetView<CosmicCompatibilityManualController> {
  const CosmicCompatibilityManualScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CosmicCompatibilityManualController>(
      init: CosmicCompatibilityManualController(
        authenticationAPIRepository: Get.find(),
      ),
      builder: (CosmicCompatibilityManualController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return Scaffold(
          backgroundColor: customColors.brandColor,
          body: controller.loader.value
              ? Center(child: CircularProgressIndicator())
              : CustomInkWell(
                  onTap: MediaQuery.of(context).viewInsets.bottom > 0
                      ? () {
                          FocusScope.of(context).unfocus();
                        }
                      : null,
                  child: Container(
                    height: double.infinity,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                          Theme.of(context).brightness ==
                                  Brightness.light
                              ? ImageConstants.noiseBgLight
                              : ImageConstants.noiseBgDark,
                        ),
                      ),
                    ),
                    child: Column(
                      children: [
                        Column(
                          children: [
                            SizedBox(
                              height: MediaQuery.of(context).padding.top,
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width,
                              height: 72,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    NehoCustomGlassEffectButton(
                                      onTap: () {
                                        Get.back();
                                      },
                                    ),
                                    SizedBox(width: 8),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width,
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  Container(
                                    width: MediaQuery.of(context).size.width,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16.0,
                                      vertical: 8.0,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CustomBaseTextWidget(
                                          title: AppConstants
                                              .compatibilityCompareTitleText
                                              .tr,
                                          fontSize: 32,
                                          fontFamily: FontConstant.archivoBold,
                                          titleColor:
                                              customColors.onBoardTitleColor,
                                          height: 1.25,
                                        ),
                                        CustomBaseTextWidget(
                                          title: AppConstants
                                              .compatibilityCompareDescText
                                              .tr,
                                          fontSize: 18,
                                          fontFamily:
                                              FontConstant.archivoRegular,
                                          titleColor:
                                              customColors.onBoardDescColor,
                                          height: 1.25,
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 24),
                                  Container(
                                    width: double.infinity,
                                    height: 260,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    child: Stack(
                                      children: [
                                        CompareProfileWidget(
                                          user: controller
                                              .partnerCompatibilityResponseModel
                                              .value
                                              .matchedUser!,
                                          current: false,
                                        ),
                                        CompareProfileWidget(
                                          user: controller
                                              .partnerCompatibilityResponseModel
                                              .value
                                              .currentUser!,
                                          current: true,
                                        ),
                                        Center(
                                          child: Container(
                                            width: 64,
                                            height: 64,
                                            padding: const EdgeInsets.all(16),
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Color(0XFF262626),
                                              border: Border.all(
                                                width: 2,
                                                color: Colors.white,
                                              ),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black
                                                      .withValues(alpha: 0.25),
                                                  blurRadius: 4,
                                                ),
                                              ],
                                            ),
                                            child: SvgPicture.asset(
                                              ImageConstants.heartCompareIcon,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 24),
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16.0,
                                      vertical: 8.0,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CustomBaseTextWidget(
                                          title:
                                              "8 ${AppConstants.dimensionsCompatibilityText.tr}",
                                          fontSize: 20,
                                          fontFamily:
                                              FontConstant.archivoMedium,
                                          titleColor:
                                              customColors.onBoardTitleColor,
                                        ),
                                        SizedBox(height: 16),
                                        SizedBox(height: 868,
                                          child: Stack(alignment: Alignment.bottomCenter,
                                            children: [
                                              Wrap(
                                                crossAxisAlignment:
                                                    WrapCrossAlignment.center,
                                                alignment: WrapAlignment.spaceBetween,
                                                spacing: 16,
                                                runSpacing: 16,
                                                children: [
                                                  getCompatibilityCompareManual(
                                                    context: context,
                                                    compatibilityDimensions: controller
                                                        .compatibilityDimensionsValue
                                                        .value
                                                        .energyAlignment,
                                                    dimensionName: "Energy Alignment",
                                                  ),
                                                  getCompatibilityCompareManual(
                                                    context: context,
                                                    compatibilityDimensions: controller
                                                        .compatibilityDimensionsValue
                                                        .value
                                                        .magneticConnection,
                                                    dimensionName:
                                                        "Magnetic Connection",
                                                  ),
                                                  getCompatibilityCompareManual(
                                                    context: context,
                                                    compatibilityDimensions: controller
                                                        .compatibilityDimensionsValue
                                                        .value
                                                        .cosmicTiming,
                                                    dimensionName: "Cosmic Timing",
                                                  ),
                                                  getCompatibilityCompareManual(
                                                    context: context,
                                                    compatibilityDimensions: controller
                                                        .compatibilityDimensionsValue
                                                        .value
                                                        .passionIntimacy,
                                                    dimensionName:
                                                        "Passion & Intimacy",
                                                  ),
                                                  getCompatibilityCompareManual(
                                                    context: context,
                                                    compatibilityDimensions: controller
                                                        .compatibilityDimensionsValue
                                                        .value
                                                        .mindHarmony,
                                                    dimensionName: "Mind Harmony",
                                                  ),
                                                  getCompatibilityCompareManual(
                                                    context: context,
                                                    compatibilityDimensions: controller
                                                        .compatibilityDimensionsValue
                                                        .value
                                                        .lifeRhythms,
                                                    dimensionName: "Life Rhythms",
                                                  ),
                                                  getCompatibilityCompareManual(
                                                    context: context,
                                                    compatibilityDimensions: controller
                                                        .compatibilityDimensionsValue
                                                        .value
                                                        .heartSync,
                                                    dimensionName: "Heart Sync",
                                                  ),
                                                  getCompatibilityCompareManual(
                                                    context: context,
                                                    compatibilityDimensions: controller
                                                        .compatibilityDimensionsValue
                                                        .value
                                                        .wellnessVitality,
                                                    dimensionName:
                                                        "Wellness & Vitality",
                                                  ),
                                                ],
                                              ),
                                              ClipRect(
                                                child: BackdropFilter(
                                                  filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                                                  child: Container(alignment: Alignment.center,
                                                    height: 647,
                                                    decoration: BoxDecoration(
                                                       color: customColors.primaryButtonBgColor?.withAlpha(3),
                                                    ),child:
                                                    Column(crossAxisAlignment: CrossAxisAlignment.center,
                                                      mainAxisAlignment: MainAxisAlignment.center,children: [
                                                        CustomBaseTextWidget(
                                                          title: AppConstants
                                                              .unlockAstrology
                                                              .tr,
                                                          fontSize: 24,
                                                          fontFamily: FontConstant.archivoBold,
                                                          titleColor:
                                                          customColors.onBoardTitleColor,
                                                          height: 1.25,titleTextAlign: TextAlign.center,
                                                        ).paddingSymmetric(horizontal: 40),SizedBox(height:4),
                                                        CustomBaseTextWidget(
                                                          title: AppConstants
                                                              .unlockAstrologyDes
                                                              .tr,
                                                          fontSize: 16,
                                                          fontFamily:
                                                          FontConstant.archivoRegular,
                                                          titleColor:
                                                          customColors.onBoardDescColor,
                                                          height: 1.25,titleTextAlign: TextAlign.center,
                                                        ),SizedBox(height:24),
                                                        SizedBox(height: 48,width: 163,
                                                          child: NehoCustomButton(
                                                            buttonText:
                                                           "${AppConstants.unlockAstrologyButtonPay.tr} ₹99 ${AppConstants.unlockAstrologyButtonUnlock.tr}",
                                                            isPrimary: true,
                                                            onCustomButtonTap: () {
                                                            },
                                                          ),
                                                        ),
                                                      ],),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(height: 16),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: MediaQuery.of(context).viewInsets.bottom > 0
                              ? Container()
                              : Row(
                                children: [  controller.backFromHistory.value?SizedBox():Expanded(
                                  child: NehoCustomButton(
                                    buttonText:
                                    AppConstants.save.tr,
                                    secondary: true,
                                    onCustomButtonTap: () async {
await controller.saveCompareMatchAPI(context: context,
    saveCompareMatchRequestModel:{
      ...controller.partnerCompatibilityResponseModel.value.toJson(),
      "is_purchase": true,
    },
);

                                    },loading: controller.saveCompareMatchLoader.value,
                                  ),
                                ),controller.backFromHistory.value?SizedBox():SizedBox(width:10),
                                  Expanded(
                                    child: NehoCustomButton(
                                        buttonText:
                                        controller.backFromHistory.value?AppConstants.shareWithPartnerText.tr:AppConstants.share.tr,
                                        isPrimary: true,
                                        onCustomButtonTap: () {
                                          SharePlus.instance.share(
                                              ShareParams(text: 'check out my website https://example.com')
                                          );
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
        );
      },
    );
  }

  Widget getCompatibilityCompareManual({
    required BuildContext context,
    int? compatibilityDimensions,
    String? dimensionName,
  }) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return compatibilityDimensions != null
        ? Container(
            height: 206,
            width: (MediaQuery.of(context).size.width - 48) / 2,
            padding: const EdgeInsets.all(16),
            decoration: ShapeDecoration(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.all(Radius.circular(16)),
              ),
              color: customColors.customTextFieldFilledColor,
            ),
            child: Column(
              children: [
                AnimatedCircularProgressCircle(
                  percent: compatibilityDimensions.toDouble(),
                  inactiveColor: customColors.customTextFieldBorderColor!,
                  activeColor: controller.getColorPercentWise(
                    percentage: compatibilityDimensions,
                    context: context,
                  ),
                  centerWidget: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 48,
                        height: 48,
                        child: SvgPicture.asset(
                          controller.getDimensionIllustration(
                            name: dimensionName!,
                          ),
                        ),
                      ),
                      CustomBaseTextWidget(
                        title: "$compatibilityDimensions%",
                        fontSize: 16,
                        fontFamily: FontConstant.archivoBold,
                        titleColor: customColors.onBoardTitleColor,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: CustomBaseTextWidget(
                    title: dimensionName,
                    titleColor: customColors.onBoardTitleColor,
                    fontSize: 14,
                    fontFamily: FontConstant.archivoMedium,
                    maxLine: 1,
                    textOverflow: TextOverflow.visible,
                  ),
                ),
              ],
            ),
          )
        : Container();
  }

  Widget profileWidget({
    required BuildContext context,
    User? user,
    required bool current,
  }) {
    return user != null
        ? CompareProfileWidget(user: user, current: current)
        : Container();
  }
}
