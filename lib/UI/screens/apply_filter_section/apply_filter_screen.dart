import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/apply_filter_section/apply_filter_controller.dart';
import 'package:neho_app/UI/screens/apply_filter_section/custom_widgets/age_range_slider_widget.dart';
import 'package:neho_app/UI/screens/likes_view_section/custom_widgets/likes_view_tab_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/models/requests/advance_filter_request_model.dart';
import 'package:neho_app/infrastructure/models/requests/basic_filter_request_model.dart';

import '../../../infrastructure/commons/constants/app_constants.dart';
import '../../common_widgets/neho_custom_slider.dart';

class ApplyFilterScreen extends GetView<ApplyFilterController> {
  const ApplyFilterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ApplyFilterController>(
      init: ApplyFilterController(authenticationAPIRepository: Get.find()),
      builder: (ApplyFilterController controller) {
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
                          title: AppConstants.filterText.tr,
                          fontSize: 24,
                          titleColor: customColors.onBoardTitleColor,
                          fontFamily: FontConstant.archivoMedium,
                        ),
                      ),
                      SizedBox(width: 12),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16.0),
                  child: NehoCustomGlassContainer(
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
                            controller.currentFilterTab.value = 0;
                            controller.update();
                          },
                          selectedIndex: controller.currentFilterTab.value,
                          text: AppConstants.basicFiltersText.tr,
                        ),
                        SizedBox(width: 2),
                        LikesViewTabWidget(
                          index: 1,
                          onTabTap: () {
                            controller.currentFilterTab.value = 1;
                            controller.update();
                          },
                          selectedIndex: controller.currentFilterTab.value,
                          text: AppConstants.advanceFiltersText.tr,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height:
                      MediaQuery.of(context).size.height -
                      (72 + 76 + MediaQuery.of(context).padding.top),
                  child: controller.apiLoader.value
                      ? Center(child: CircularProgressIndicator())
                      : controller.currentFilterTab.value == 0
                      ? Column(
                          children: [
                            Expanded(
                              child: SingleChildScrollView(
                                child: Column(
                                  children: [
                                    Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.all(16.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          CustomBaseTextWidget(
                                            title: AppConstants
                                                .preferredGenderFilterTitleText
                                                .tr,
                                            fontSize: 18,
                                            fontFamily:
                                                FontConstant.archivoMedium,
                                            titleColor:
                                                customColors.onBoardTitleColor,
                                          ),
                                          SizedBox(height: 8),
                                          CustomInkWell(
                                            onTap: () async {
                                              final result = await Get.toNamed(
                                                RoutesConstants
                                                    .filterPreferredMeetingGenderScreen,
                                              );
                                              if (result != null) {
                                                if (result is String) {
                                                  if (result == "updated") {
                                                    controller.getProfileData();
                                                    controller.update();
                                                  }
                                                }
                                              }
                                            },
                                            child: Container(
                                              width: double.infinity,
                                              padding: const EdgeInsets.all(
                                                16.0,
                                              ),
                                              decoration: ShapeDecoration(
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadiusGeometry.all(
                                                        Radius.circular(16),
                                                      ),
                                                  side: BorderSide(
                                                    color: customColors
                                                        .customTextFieldBorderColor!,
                                                  ),
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    child: CustomBaseTextWidget(
                                                      title: controller
                                                          .preferredMeetingGender
                                                          .map(
                                                            (e) =>
                                                                e.toString().tr,
                                                          )
                                                          .toList()
                                                          .join(","),
                                                      titleColor: customColors
                                                          .onBoardTitleColor,
                                                      fontSize: 16,
                                                      fontFamily: FontConstant
                                                          .archivoRegular,
                                                      maxLine: 1,
                                                      textOverflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                  SvgPicture.asset(
                                                    ImageConstants
                                                        .tapForwardArrow,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.all(16.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              CustomBaseTextWidget(
                                                title: AppConstants
                                                    .maximumDistanceTitleText
                                                    .tr,
                                                fontSize: 18,
                                                fontFamily:
                                                    FontConstant.archivoMedium,
                                                titleColor: customColors
                                                    .onBoardTitleColor,
                                              ),
                                              CustomBaseTextWidget(
                                                title:
                                                    "${controller.sliderValue.value.toInt()}km",
                                                titleColor: customColors
                                                    .onBoardTitleColor,
                                                fontSize: 18,
                                                fontFamily:
                                                    FontConstant.archivoMedium,
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 16),
                                          SizedBox(
                                            width:
                                                MediaQuery.of(
                                                  context,
                                                ).size.width -
                                                32,
                                            height: 20,
                                            child: SliderTheme(
                                              data: SliderTheme.of(context)
                                                  .copyWith(
                                                    trackHeight: 20,

                                                    thumbShape:
                                                        RoundSliderThumbShape(
                                                          enabledThumbRadius: 8,
                                                        ),
                                                    overlayShape:
                                                        RoundSliderOverlayShape(
                                                          overlayRadius: 0,
                                                        ),
                                                    thumbColor: Colors.white,

                                                    trackShape:
                                                        GradientTrackShape(
                                                          gradient:
                                                              LinearGradient(
                                                                colors: [
                                                                  Color(
                                                                    0xffF7A3FF,
                                                                  ),
                                                                  Color(
                                                                    0xffEB4CFF,
                                                                  ),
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
                                                value: controller
                                                    .sliderValue
                                                    .value,
                                                onChanged: (v) {
                                                  controller.sliderValue.value =
                                                      v;
                                                  controller.update();
                                                },
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.all(16.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              CustomBaseTextWidget(
                                                title: AppConstants.ageText.tr,
                                                fontSize: 18,
                                                fontFamily:
                                                    FontConstant.archivoMedium,
                                                titleColor: customColors
                                                    .onBoardTitleColor,
                                              ),
                                              CustomBaseTextWidget(
                                                title:
                                                    "${controller.rangeValues.value.start.toInt()}-${controller.rangeValues.value.end.toInt()}",
                                                titleColor: customColors
                                                    .onBoardTitleColor,
                                                fontSize: 18,
                                                fontFamily:
                                                    FontConstant.archivoMedium,
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 16),
                                          SizedBox(
                                            width:
                                                MediaQuery.of(
                                                  context,
                                                ).size.width -
                                                32,
                                            height: 20,
                                            child: SliderTheme(
                                              data: SliderTheme.of(context).copyWith(
                                                trackHeight: 20,
                                                thumbColor: Colors.white,
                                                rangeTrackShape:
                                                    const GradientRangeTrackShape(),
                                                rangeThumbShape:
                                                    const RoundRangeSliderThumbShape(
                                                      enabledThumbRadius: 8,
                                                    ),
                                                overlayShape:
                                                    SliderComponentShape
                                                        .noOverlay,
                                                inactiveTrackColor: Colors
                                                    .purple
                                                    .withValues(alpha: 0.15),
                                              ),
                                              child: RangeSlider(
                                                min: 14,
                                                max: 64,
                                                values: controller
                                                    .rangeValues
                                                    .value,
                                                onChanged: (value) {
                                                  controller.rangeValues.value =
                                                      value;
                                                  controller.update();
                                                },
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: NehoCustomButton(
                                buttonText: AppConstants.updateText.tr,
                                isPrimary: true,
                                loading: controller.updateFilterLoading.value,
                                onCustomButtonTap:
                                    controller.updateFilterLoading.value
                                    ? () {}
                                    : () {
                                        BasicFilterRequestModel
                                        basicFilterRequest =
                                            BasicFilterRequestModel(
                                              preferredMeetingGender: controller
                                                  .preferredMeetingGender,
                                              distance: controller
                                                  .sliderValue
                                                  .value
                                                  .toInt(),
                                              minAge: controller
                                                  .rangeValues
                                                  .value
                                                  .start
                                                  .toInt(),
                                              maxAge: controller
                                                  .rangeValues
                                                  .value
                                                  .end
                                                  .toInt(),
                                            );
                                        AppConstants.basicFilterRequestModel =
                                            basicFilterRequest;

                                        log(
                                          "basicFilterRequest : ${basicFilterRequestModelToJson(basicFilterRequest)}",
                                        );
                                        Get.back(result: "filter_apply");
                                      },
                              ),
                            ),
                          ],
                        )
                      : Stack(
                          children: [
                            Column(
                              children: [
                                Expanded(
                                  child: SingleChildScrollView(
                                    child: Column(
                                      children: [
                                        Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.all(16.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              CustomBaseTextWidget(
                                                title: AppConstants
                                                    .hopingToFindTitleText
                                                    .tr,
                                                fontSize: 18,
                                                fontFamily:
                                                    FontConstant.archivoMedium,
                                                titleColor: customColors
                                                    .onBoardTitleColor,
                                              ),
                                              SizedBox(height: 8),
                                              CustomInkWell(
                                                onTap: () async {
                                                  final result = await Get.toNamed(
                                                    RoutesConstants
                                                        .filterHopingFindScreen,
                                                  );
                                                  if (result != null) {
                                                    if (result is String) {
                                                      if (result == "updated") {
                                                        controller
                                                            .getProfileData();
                                                        controller.update();
                                                      }
                                                    }
                                                  }
                                                },
                                                child: Container(
                                                  width: double.infinity,
                                                  padding: const EdgeInsets.all(
                                                    16.0,
                                                  ),
                                                  decoration: ShapeDecoration(
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadiusGeometry.all(
                                                            Radius.circular(16),
                                                          ),
                                                      side: BorderSide(
                                                        color: customColors
                                                            .customTextFieldBorderColor!,
                                                      ),
                                                    ),
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      Expanded(
                                                        child: CustomBaseTextWidget(
                                                          title: controller
                                                              .relationShipGoal
                                                              .map(
                                                                (e) => e
                                                                    .toString()
                                                                    .tr,
                                                              )
                                                              .toList()
                                                              .join(","),
                                                          titleColor: customColors
                                                              .onBoardTitleColor,
                                                          fontSize: 16,
                                                          fontFamily: FontConstant
                                                              .archivoRegular,
                                                          maxLine: 1,
                                                          textOverflow:
                                                              TextOverflow
                                                                  .ellipsis,
                                                        ),
                                                      ),
                                                      SvgPicture.asset(
                                                        ImageConstants
                                                            .tapForwardArrow,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.all(16.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              CustomBaseTextWidget(
                                                title: AppConstants
                                                    .thingsLikeTitleText
                                                    .tr,
                                                fontSize: 18,
                                                fontFamily:
                                                    FontConstant.archivoMedium,
                                                titleColor: customColors
                                                    .onBoardTitleColor,
                                              ),
                                              SizedBox(height: 8),
                                              CustomInkWell(
                                                onTap: () async {
                                                  final result = await Get.toNamed(
                                                    RoutesConstants
                                                        .filterInterestsScreen,
                                                  );
                                                  if (result != null) {
                                                    if (result is String) {
                                                      if (result == "updated") {
                                                        controller
                                                            .getProfileData();
                                                        controller.update();
                                                      }
                                                    }
                                                  }
                                                },
                                                child: Container(
                                                  width: double.infinity,
                                                  padding: const EdgeInsets.all(
                                                    16.0,
                                                  ),
                                                  decoration: ShapeDecoration(
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadiusGeometry.all(
                                                            Radius.circular(16),
                                                          ),
                                                      side: BorderSide(
                                                        color: customColors
                                                            .customTextFieldBorderColor!,
                                                      ),
                                                    ),
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      Expanded(
                                                        child: CustomBaseTextWidget(
                                                          title: controller
                                                              .interests
                                                              .map(
                                                                (e) => e
                                                                    .toString()
                                                                    .tr,
                                                              )
                                                              .toList()
                                                              .join(","),
                                                          titleColor: customColors
                                                              .onBoardTitleColor,
                                                          fontSize: 16,
                                                          fontFamily: FontConstant
                                                              .archivoRegular,
                                                          maxLine: 1,
                                                          textOverflow:
                                                              TextOverflow
                                                                  .ellipsis,
                                                        ),
                                                      ),
                                                      SvgPicture.asset(
                                                        ImageConstants
                                                            .tapForwardArrow,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.all(16.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  CustomBaseTextWidget(
                                                    title:
                                                        AppConstants.height.tr,
                                                    fontSize: 18,
                                                    fontFamily: FontConstant
                                                        .archivoMedium,
                                                    titleColor: customColors
                                                        .onBoardTitleColor,
                                                  ),
                                                  CustomBaseTextWidget(
                                                    title:
                                                        "${controller.heightRangeValues.value.start.toInt()}cm - ${controller.heightRangeValues.value.end.toInt()}cm",
                                                    titleColor: customColors
                                                        .onBoardTitleColor,
                                                    fontSize: 18,
                                                    fontFamily: FontConstant
                                                        .archivoMedium,
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 16),
                                              SizedBox(
                                                width:
                                                    MediaQuery.of(
                                                      context,
                                                    ).size.width -
                                                    32,
                                                height: 20,
                                                child: SliderTheme(
                                                  data: SliderTheme.of(context).copyWith(
                                                    trackHeight: 20,
                                                    thumbColor: Colors.white,
                                                    rangeTrackShape:
                                                        const GradientRangeTrackShape(),
                                                    rangeThumbShape:
                                                        const RoundRangeSliderThumbShape(
                                                          enabledThumbRadius: 8,
                                                        ),
                                                    overlayShape:
                                                        SliderComponentShape
                                                            .noOverlay,
                                                    inactiveTrackColor: Colors
                                                        .purple
                                                        .withValues(
                                                          alpha: 0.15,
                                                        ),
                                                  ),
                                                  child: RangeSlider(
                                                    min: 120,
                                                    max: 220,
                                                    values: controller
                                                        .heightRangeValues
                                                        .value,
                                                    onChanged: (value) {
                                                      controller
                                                              .heightRangeValues
                                                              .value =
                                                          value;
                                                      controller.update();
                                                    },
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.all(16.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              CustomBaseTextWidget(
                                                title: AppConstants
                                                    .workoutTitleText
                                                    .tr,
                                                fontSize: 18,
                                                fontFamily:
                                                    FontConstant.archivoMedium,
                                                titleColor: customColors
                                                    .onBoardTitleColor,
                                              ),
                                              SizedBox(height: 8),
                                              CustomInkWell(
                                                onTap: () async {
                                                  final result = await Get.toNamed(
                                                    RoutesConstants
                                                        .filterWorkoutScreen,
                                                    arguments: AppConstants
                                                        .advanceFilterRequestModel
                                                        .workout,
                                                  );
                                                  if (result != null) {
                                                    if (result is String) {
                                                      if (result == "updated") {
                                                        controller
                                                            .getProfileData();
                                                        controller.update();
                                                      }
                                                    }
                                                  }
                                                },
                                                child: Container(
                                                  width: double.infinity,
                                                  padding: const EdgeInsets.all(
                                                    16.0,
                                                  ),
                                                  decoration: ShapeDecoration(
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadiusGeometry.all(
                                                            Radius.circular(16),
                                                          ),
                                                      side: BorderSide(
                                                        color: customColors
                                                            .customTextFieldBorderColor!,
                                                      ),
                                                    ),
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      Expanded(
                                                        child: CustomBaseTextWidget(
                                                          title:
                                                              AppConstants
                                                                          .advanceFilterRequestModel
                                                                          .workout !=
                                                                      null &&
                                                                  AppConstants
                                                                      .advanceFilterRequestModel
                                                                      .workout!
                                                                      .isNotEmpty
                                                              ? AppConstants
                                                                    .advanceFilterRequestModel
                                                                    .workout!
                                                                    .tr
                                                              : AppConstants
                                                                    .selectText
                                                                    .tr,
                                                          titleColor: customColors
                                                              .onBoardTitleColor,
                                                          fontSize: 16,
                                                          fontFamily: FontConstant
                                                              .archivoRegular,
                                                          maxLine: 1,
                                                          textOverflow:
                                                              TextOverflow
                                                                  .ellipsis,
                                                        ),
                                                      ),
                                                      SvgPicture.asset(
                                                        ImageConstants
                                                            .tapForwardArrow,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.all(16.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              CustomBaseTextWidget(
                                                title: AppConstants
                                                    .drinkingTitleText
                                                    .tr,
                                                fontSize: 18,
                                                fontFamily:
                                                    FontConstant.archivoMedium,
                                                titleColor: customColors
                                                    .onBoardTitleColor,
                                              ),
                                              SizedBox(height: 8),
                                              CustomInkWell(
                                                onTap: () async {
                                                  final result = await Get.toNamed(
                                                    RoutesConstants
                                                        .filterDrinkingScreen,
                                                    arguments: AppConstants
                                                        .advanceFilterRequestModel
                                                        .drinking,
                                                  );
                                                  if (result != null) {
                                                    if (result is String) {
                                                      if (result == "updated") {
                                                        controller
                                                            .getProfileData();
                                                        controller.update();
                                                      }
                                                    }
                                                  }
                                                },
                                                child: Container(
                                                  width: double.infinity,
                                                  padding: const EdgeInsets.all(
                                                    16.0,
                                                  ),
                                                  decoration: ShapeDecoration(
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadiusGeometry.all(
                                                            Radius.circular(16),
                                                          ),
                                                      side: BorderSide(
                                                        color: customColors
                                                            .customTextFieldBorderColor!,
                                                      ),
                                                    ),
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      Expanded(
                                                        child: CustomBaseTextWidget(
                                                          title:
                                                              AppConstants
                                                                          .advanceFilterRequestModel
                                                                          .drinking !=
                                                                      null &&
                                                                  AppConstants
                                                                      .advanceFilterRequestModel
                                                                      .drinking!
                                                                      .isNotEmpty
                                                              ? AppConstants
                                                                    .advanceFilterRequestModel
                                                                    .drinking!
                                                                    .tr
                                                              : AppConstants
                                                                    .selectText
                                                                    .tr,
                                                          titleColor: customColors
                                                              .onBoardTitleColor,
                                                          fontSize: 16,
                                                          fontFamily: FontConstant
                                                              .archivoRegular,
                                                          maxLine: 1,
                                                          textOverflow:
                                                              TextOverflow
                                                                  .ellipsis,
                                                        ),
                                                      ),
                                                      SvgPicture.asset(
                                                        ImageConstants
                                                            .tapForwardArrow,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.all(16.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              CustomBaseTextWidget(
                                                title: AppConstants
                                                    .smokingTitleText
                                                    .tr,
                                                fontSize: 18,
                                                fontFamily:
                                                    FontConstant.archivoMedium,
                                                titleColor: customColors
                                                    .onBoardTitleColor,
                                              ),
                                              SizedBox(height: 8),
                                              CustomInkWell(
                                                onTap: () async {
                                                  final result = await Get.toNamed(
                                                    RoutesConstants
                                                        .filterSmokingScreen,
                                                    arguments: AppConstants
                                                        .advanceFilterRequestModel
                                                        .smoking,
                                                  );
                                                  if (result != null) {
                                                    if (result is String) {
                                                      if (result == "updated") {
                                                        controller
                                                            .getProfileData();
                                                        controller.update();
                                                      }
                                                    }
                                                  }
                                                },
                                                child: Container(
                                                  width: double.infinity,
                                                  padding: const EdgeInsets.all(
                                                    16.0,
                                                  ),
                                                  decoration: ShapeDecoration(
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadiusGeometry.all(
                                                            Radius.circular(16),
                                                          ),
                                                      side: BorderSide(
                                                        color: customColors
                                                            .customTextFieldBorderColor!,
                                                      ),
                                                    ),
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      Expanded(
                                                        child: CustomBaseTextWidget(
                                                          title:
                                                              AppConstants
                                                                          .advanceFilterRequestModel
                                                                          .smoking !=
                                                                      null &&
                                                                  AppConstants
                                                                      .advanceFilterRequestModel
                                                                      .smoking!
                                                                      .isNotEmpty
                                                              ? AppConstants
                                                                    .advanceFilterRequestModel
                                                                    .smoking!
                                                                    .tr
                                                              : AppConstants
                                                                    .selectText
                                                                    .tr,
                                                          titleColor: customColors
                                                              .onBoardTitleColor,
                                                          fontSize: 16,
                                                          fontFamily: FontConstant
                                                              .archivoRegular,
                                                          maxLine: 1,
                                                          textOverflow:
                                                              TextOverflow
                                                                  .ellipsis,
                                                        ),
                                                      ),
                                                      SvgPicture.asset(
                                                        ImageConstants
                                                            .tapForwardArrow,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.all(16.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              CustomBaseTextWidget(
                                                title: AppConstants
                                                    .starSignTitleText
                                                    .tr,
                                                fontSize: 18,
                                                fontFamily:
                                                    FontConstant.archivoMedium,
                                                titleColor: customColors
                                                    .onBoardTitleColor,
                                              ),
                                              SizedBox(height: 8),
                                              CustomInkWell(
                                                onTap: () async {
                                                  final result = await Get.toNamed(
                                                    RoutesConstants
                                                        .filterStarSignScreen,
                                                    arguments: AppConstants
                                                        .advanceFilterRequestModel
                                                        .starSign,
                                                  );
                                                  if (result != null) {
                                                    if (result is String) {
                                                      if (result == "updated") {
                                                        controller
                                                            .getProfileData();
                                                        controller.update();
                                                      }
                                                    }
                                                  }
                                                },
                                                child: Container(
                                                  width: double.infinity,
                                                  padding: const EdgeInsets.all(
                                                    16.0,
                                                  ),
                                                  decoration: ShapeDecoration(
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadiusGeometry.all(
                                                            Radius.circular(16),
                                                          ),
                                                      side: BorderSide(
                                                        color: customColors
                                                            .customTextFieldBorderColor!,
                                                      ),
                                                    ),
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      Expanded(
                                                        child: CustomBaseTextWidget(
                                                          title:
                                                              AppConstants
                                                                          .advanceFilterRequestModel
                                                                          .starSign !=
                                                                      null &&
                                                                  AppConstants
                                                                      .advanceFilterRequestModel
                                                                      .starSign!
                                                                      .isNotEmpty
                                                              ? AppConstants
                                                                    .advanceFilterRequestModel
                                                                    .starSign!
                                                                    .tr
                                                              : AppConstants
                                                                    .selectText
                                                                    .tr,
                                                          titleColor: customColors
                                                              .onBoardTitleColor,
                                                          fontSize: 16,
                                                          fontFamily: FontConstant
                                                              .archivoRegular,
                                                          maxLine: 1,
                                                          textOverflow:
                                                              TextOverflow
                                                                  .ellipsis,
                                                        ),
                                                      ),
                                                      SvgPicture.asset(
                                                        ImageConstants
                                                            .tapForwardArrow,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.all(16.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              CustomBaseTextWidget(
                                                title: AppConstants.religion.tr,
                                                fontSize: 18,
                                                fontFamily:
                                                    FontConstant.archivoMedium,
                                                titleColor: customColors
                                                    .onBoardTitleColor,
                                              ),
                                              SizedBox(height: 8),
                                              CustomInkWell(
                                                onTap: () async {
                                                  final result = await Get.toNamed(
                                                    RoutesConstants
                                                        .filterReligionScreen,
                                                    arguments: AppConstants
                                                        .advanceFilterRequestModel
                                                        .religion,
                                                  );
                                                  if (result != null) {
                                                    if (result is String) {
                                                      if (result == "updated") {
                                                        controller
                                                            .getProfileData();
                                                        controller.update();
                                                      }
                                                    }
                                                  }
                                                },
                                                child: Container(
                                                  width: double.infinity,
                                                  padding: const EdgeInsets.all(
                                                    16.0,
                                                  ),
                                                  decoration: ShapeDecoration(
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadiusGeometry.all(
                                                            Radius.circular(16),
                                                          ),
                                                      side: BorderSide(
                                                        color: customColors
                                                            .customTextFieldBorderColor!,
                                                      ),
                                                    ),
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      Expanded(
                                                        child: CustomBaseTextWidget(
                                                          title:
                                                              AppConstants
                                                                          .advanceFilterRequestModel
                                                                          .religion !=
                                                                      null &&
                                                                  AppConstants
                                                                      .advanceFilterRequestModel
                                                                      .religion!
                                                                      .isNotEmpty
                                                              ? AppConstants
                                                                    .advanceFilterRequestModel
                                                                    .religion!
                                                                    .tr
                                                              : AppConstants
                                                                    .selectText
                                                                    .tr,
                                                          titleColor: customColors
                                                              .onBoardTitleColor,
                                                          fontSize: 16,
                                                          fontFamily: FontConstant
                                                              .archivoRegular,
                                                          maxLine: 1,
                                                          textOverflow:
                                                              TextOverflow
                                                                  .ellipsis,
                                                        ),
                                                      ),
                                                      SvgPicture.asset(
                                                        ImageConstants
                                                            .tapForwardArrow,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: NehoCustomButton(
                                    buttonText: AppConstants.updateText.tr,
                                    isPrimary: true,
                                    loading:
                                        controller.updateFilterLoading.value,
                                    onCustomButtonTap:
                                        controller.updateFilterLoading.value
                                        ? () {}
                                        : () {
                                            if (controller
                                                        .userDataModel
                                                        .value
                                                        .isPremium !=
                                                    null &&
                                                controller
                                                    .userDataModel
                                                    .value
                                                    .isPremium!) {
                                              AdvanceFilterRequestModel
                                              advanceFilterRequestModel =
                                                  AdvanceFilterRequestModel(
                                                    relationshipGoal: controller
                                                        .relationShipGoal,
                                                    interests:
                                                        controller.interests,
                                                    minHeight: controller
                                                        .heightRangeValues
                                                        .value
                                                        .start
                                                        .toInt(),
                                                    maxHeight: controller
                                                        .heightRangeValues
                                                        .value
                                                        .end
                                                        .toInt(),
                                                    workout: AppConstants
                                                        .advanceFilterRequestModel
                                                        .workout,
                                                    drinking: AppConstants
                                                        .advanceFilterRequestModel
                                                        .drinking,
                                                    starSign: AppConstants
                                                        .advanceFilterRequestModel
                                                        .starSign,
                                                    smoking: AppConstants
                                                        .advanceFilterRequestModel
                                                        .smoking,
                                                    religion: AppConstants
                                                        .advanceFilterRequestModel
                                                        .religion,
                                                  );
                                              AppConstants
                                                      .advanceFilterRequestModel =
                                                  advanceFilterRequestModel;
                                              log(
                                                "advanceFilterRequestModel : ${advanceFilterRequestModelToJson(advanceFilterRequestModel)}",
                                              );

                                              Get.back(result: "filter_apply");
                                            }
                                          },
                                  ),
                                ),
                              ],
                            ),
                            Visibility(
                              visible:
                                  !(controller.userDataModel.value.isPremium !=
                                          null &&
                                      controller
                                          .userDataModel
                                          .value
                                          .isPremium!),
                              child: GlassContainer(
                                width: double.infinity,
                                height: double.infinity,
                                blur: 10,
                                color: Colors.white.withValues(alpha: 0.1),
                                borderColor: Colors.white,
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Column(
                                      children: [
                                        CustomBaseTextWidget(
                                          title: AppConstants
                                              .unlockAdvanceFilterTitleText
                                              .tr,
                                          fontSize: 24,
                                          fontFamily:
                                              FontConstant.archivoSemiBold,
                                          titleColor:
                                              customColors.onBoardTitleColor,
                                        ),
                                        SizedBox(height: 4),
                                        CustomBaseTextWidget(
                                          title: AppConstants
                                              .unlockAdvanceFilterDescText
                                              .tr,
                                          fontSize: 16,
                                          fontFamily:
                                              FontConstant.archivoRegular,
                                          titleColor:
                                              customColors.onBoardDescColor,
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 24),
                                    NehoCustomButton(
                                      buttonText:
                                          AppConstants.daysFreeTrialText.tr,
                                      isPrimary: true,
                                      onCustomButtonTap: () {},
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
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
