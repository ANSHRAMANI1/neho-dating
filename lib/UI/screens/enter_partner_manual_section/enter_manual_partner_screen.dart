import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_places_autocomplete_text_field/google_places_autocomplete_text_field.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_text_form_field.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/enter_partner_manual_section/enter_manual_partner_controller.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_main_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/apis/api_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

class EnterManualPartnerScreen extends GetView<EnterManualPartnerController> {
  const EnterManualPartnerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EnterManualPartnerController>(
      init: EnterManualPartnerController(
        authenticationAPIRepository: Get.find(),
      ),
      builder: (EnterManualPartnerController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return Scaffold(
          backgroundColor: customColors.brandColor,
          body: CustomInkWell(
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
                      SizedBox(height: MediaQuery.of(context).padding.top),
                      SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: 72,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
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
                                      title: AppConstants
                                          .partnerDetailsTitleText
                                          .tr,
                                      fontSize: 32,
                                      fontFamily: FontConstant.archivoBold,
                                      titleColor:
                                          customColors.onBoardTitleColor,
                                      height: 1.25,
                                    ),
                                    CustomBaseTextWidget(
                                      title: AppConstants
                                          .partnerDetailsDescText
                                          .tr,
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
                              child: Form(
                                key: controller.nameGenderFormKey,
                                autovalidateMode: controller
                                    .nameGenderFormAutoValidateMode
                                    .value,
                                child: Column(
                                  children: [
                                    NehoCustomTextFormField(
                                      textEditingController:
                                          controller.nameController.value,
                                      hintText:
                                          AppConstants.enterNameHintText.tr,
                                      focusNode: controller.nameFocusNode.value,
                                      hasFocus: controller
                                          .nameFocusNode
                                          .value
                                          .hasFocus,
                                      customValidator: (value) {
                                        if (value != null && value.isNotEmpty) {
                                          return null;
                                        } else {
                                          return AppConstants
                                              .enterNameValidText
                                              .tr;
                                        }
                                      },
                                      textInputAction: TextInputAction.next,
                                      textInputType: TextInputType.text,
                                    ),
                                    SizedBox(height: 8),
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          CustomBaseTextWidget(
                                            title: AppConstants
                                                .selectGenderText
                                                .tr,
                                            titleColor:
                                                controller.showGenderError.value
                                                ? customColors.errorColor
                                                : customColors
                                                      .onBoardTitleColor,
                                            fontSize: 16,
                                            fontFamily:
                                                FontConstant.archivoMedium,
                                          ),
                                          SizedBox(height: 8),
                                          Column(
                                            children: List<Widget>.generate(controller.genderModelList.length, (
                                              index,
                                            ) {
                                              GenderModel genderModel =
                                                  controller.genderModelList
                                                      .elementAt(index);
                                              return CustomInkWell(
                                                onTap: () {
                                                  controller
                                                          .selectedGenderIndex
                                                          .value =
                                                      index;
                                                  controller
                                                          .showGenderError
                                                          .value =
                                                      false;
                                                  controller.update();
                                                },
                                                child: Container(
                                                  width: double.infinity,
                                                  margin: const EdgeInsets.only(
                                                    bottom: 8,
                                                  ),
                                                  height: 56,
                                                  decoration: ShapeDecoration(
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadiusGeometry.all(
                                                            Radius.circular(
                                                              16.0,
                                                            ),
                                                          ),
                                                      side: BorderSide(
                                                        color:
                                                            controller
                                                                    .selectedGenderIndex
                                                                    .value ==
                                                                index
                                                            ? customColors
                                                                  .customTextFieldActiveBorderColor!
                                                            : customColors
                                                                  .customTextFieldBorderColor!,
                                                      ),
                                                    ),
                                                    color:
                                                        controller
                                                                .selectedGenderIndex
                                                                .value ==
                                                            index
                                                        ? customColors
                                                              .customTextFieldActiveFilledColor!
                                                        : customColors
                                                              .selectionInActiveColor!,
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 16.0,
                                                        ),
                                                    child: Row(
                                                      children: [
                                                        SvgPicture.asset(
                                                          genderModel.imagePath,
                                                          colorFilter: ColorFilter.mode(
                                                            controller
                                                                        .selectedGenderIndex
                                                                        .value ==
                                                                    index
                                                                ? customColors
                                                                      .onBoardTitleColor!
                                                                : customColors
                                                                      .onBoardDescColor!,
                                                            BlendMode.srcIn,
                                                          ),
                                                        ),
                                                        SizedBox(width: 8),
                                                        Expanded(
                                                          child: CustomBaseTextWidget(
                                                            title: genderModel
                                                                .genderText.tr,
                                                            titleColor:
                                                                controller
                                                                        .selectedGenderIndex
                                                                        .value ==
                                                                    index
                                                                ? customColors
                                                                      .onBoardTitleColor
                                                                : customColors
                                                                      .onBoardDescColor,
                                                            fontSize: 16,
                                                            fontFamily: FontConstant
                                                                .archivoRegular,
                                                          ),
                                                        ),
                                                        SizedBox(width: 8),

                                                        Container(
                                                          width: 20,
                                                          height: 20,
                                                          decoration: BoxDecoration(
                                                            color: Colors
                                                                .transparent,
                                                            shape:
                                                                BoxShape.circle,
                                                            border: Border.all(
                                                              color:
                                                                  controller
                                                                          .selectedGenderIndex
                                                                          .value ==
                                                                      index
                                                                  ? customColors
                                                                        .onBoardTitleColor!
                                                                  : customColors
                                                                        .customTextFieldBorderColor!,
                                                              width:
                                                                  controller
                                                                          .selectedGenderIndex
                                                                          .value ==
                                                                      index
                                                                  ? 6.0
                                                                  : 1,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }),
                                          ),

                                          GooglePlacesAutoCompleteTextFormField(
                                            textEditingController: controller
                                                .placeController
                                                .value,
                                            config: GoogleApiConfig(
                                              apiKey: APIConstant.apiKey,
                                              fetchPlaceDetailsWithCoordinates:
                                                  true,
                                              debounceTime: 400,
                                              placeTypeRestriction:
                                                  PlaceType.city,
                                            ),
                                            validator: (value) {
                                              if (value!.isEmpty ||
                                                  controller.placeLat == null ||
                                                  controller.placeLong ==
                                                      null) {
                                                return "Please select place from suggestions";
                                              } else {
                                                return null;
                                              }
                                            },
                                            onPredictionWithCoordinatesReceived:
                                                (prediction) {
                                                  log(
                                                    "Coordinates: (${prediction.lat},${prediction.lng})",
                                                  );
                                                  controller.placeLat =
                                                      double.parse(
                                                        prediction.lat!,
                                                      );
                                                  controller.placeLong =
                                                      double.parse(
                                                        prediction.lng!,
                                                      );
                                                  controller.update();
                                                },
                                            onSuggestionClicked: (prediction) {
                                              log(
                                                "Clicked Coordinates: (${prediction.lat},${prediction.lng})",
                                              );
                                              controller
                                                      .placeController
                                                      .value
                                                      .text =
                                                  prediction.description!;
                                              controller
                                                      .placeController
                                                      .value
                                                      .selection =
                                                  TextSelection.fromPosition(
                                                    TextPosition(
                                                      offset: prediction
                                                          .description!
                                                          .length,
                                                    ),
                                                  );
                                            },
                                            predictionsStyle: TextStyle(
                                              color:
                                                  customColors.onBoardDescColor,
                                            ),
                                            style: TextStyle(
                                              color: customColors
                                                  .customTextFieldPrefixIconColor,
                                            ),
                                            decoration: InputDecoration(
                                              hintText: AppConstants
                                                  .placeOfBirthHintText
                                                  .tr,
                                              errorStyle: TextStyle(
                                                color: customColors.errorColor,
                                                fontSize: 14,
                                                fontFamily:
                                                    FontConstant.archivoRegular,
                                              ),
                                              hintStyle: TextStyle(
                                                color: customColors
                                                    .customTextFieldHintTextColor,
                                              ),
                                              filled: true,
                                              fillColor:
                                                  controller
                                                      .placeFocusNode
                                                      .value
                                                      .hasFocus
                                                  ? customColors
                                                        .customTextFieldActiveFilledColor
                                                  : customColors
                                                        .customTextFieldFilledColor,
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                    vertical: 16,
                                                    horizontal: 16,
                                                  ),
                                              border: OutlineInputBorder(
                                                borderRadius: BorderRadius.all(
                                                  Radius.circular(16),
                                                ),
                                                borderSide: BorderSide(
                                                  width: 1,
                                                  color: customColors
                                                      .customTextFieldBorderColor!,
                                                ),
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.all(
                                                  Radius.circular(16),
                                                ),
                                                borderSide: BorderSide(
                                                  width: 1,
                                                  color: customColors
                                                      .customTextFieldBorderColor!,
                                                ),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.all(
                                                  Radius.circular(16),
                                                ),
                                                borderSide: BorderSide(
                                                  width: 1,
                                                  color: customColors
                                                      .customTextFieldActiveBorderColor!,
                                                ),
                                              ),
                                              errorBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.all(
                                                  Radius.circular(16),
                                                ),
                                                borderSide: BorderSide(
                                                  width: 1,
                                                  color:
                                                      customColors.errorColor!,
                                                ),
                                              ),
                                              focusedErrorBorder:
                                                  OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.all(
                                                          Radius.circular(16),
                                                        ),
                                                    borderSide: BorderSide(
                                                      width: 1,
                                                      color: customColors
                                                          .errorColor!,
                                                    ),
                                                  ),
                                            ),
                                          ),
                                          SizedBox(height: 8),
                                          CustomInkWell(
                                            onTap: () {
                                              controller.bottomSheetOpen.value =
                                                  true;
                                              controller.update();
                                              controller
                                                  .showCupertinoDatePicker(
                                                    context,
                                                  );
                                            },
                                            child: Container(
                                              width: double.infinity,
                                              height: 56,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 16,
                                                  ),
                                              decoration: ShapeDecoration(
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadiusGeometry.all(
                                                        Radius.circular(16),
                                                      ),
                                                  side: BorderSide(
                                                    color:
                                                        controller
                                                            .selectedDate
                                                            .value
                                                            .isNotEmpty
                                                        ? customColors
                                                              .customTextFieldActiveBorderColor!
                                                        : controller
                                                              .showDOBError
                                                              .value
                                                        ? customColors
                                                              .errorColor!
                                                        : customColors
                                                              .customTextFieldBorderColor!,
                                                  ),
                                                ),
                                                color:
                                                    controller
                                                        .selectedDate
                                                        .value
                                                        .isNotEmpty
                                                    ? customColors
                                                          .customTextFieldActiveFilledColor
                                                    : controller
                                                          .showDOBError
                                                          .value
                                                    ? customColors
                                                          .customTextFieldActiveFilledColor!
                                                    : customColors
                                                          .customTextFieldFilledColor,
                                              ),
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: CustomBaseTextWidget(
                                                      title:
                                                          controller
                                                              .selectedDate
                                                              .value
                                                              .isNotEmpty
                                                          ? controller
                                                                .selectedDate
                                                                .value
                                                          : AppConstants
                                                                .dateOfBirthHintText
                                                                .tr,
                                                      titleColor:
                                                          controller
                                                              .selectedDate
                                                              .value
                                                              .isNotEmpty
                                                          ? customColors
                                                                .onBoardTitleColor
                                                          : customColors
                                                                .onBoardDescColor,
                                                      fontFamily: FontConstant
                                                          .archivoRegular,
                                                      fontSize: 16,
                                                    ),
                                                  ),
                                                  SvgPicture.asset(
                                                    ImageConstants.dateIcon,
                                                    colorFilter: ColorFilter.mode(
                                                      customColors
                                                          .onBoardTitleColor!,
                                                      BlendMode.srcIn,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Visibility(
                                            visible:
                                                controller.showDOBError.value,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    vertical: 4.0,
                                                  ),
                                              child: CustomBaseErrorTextWidget(
                                                title: AppConstants
                                                    .dateOfBirthValidText
                                                    .tr,
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: 8),
                                          CustomInkWell(
                                            onTap: () {
                                              controller.bottomSheetOpen.value =
                                                  true;
                                              controller.update();
                                              controller
                                                  .showCupertinoTimePicker(
                                                    context,
                                                  );
                                            },

                                            child: Container(
                                              width: double.infinity,
                                              height: 56,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 16,
                                                  ),
                                              decoration: ShapeDecoration(
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadiusGeometry.all(
                                                        Radius.circular(16),
                                                      ),
                                                  side: BorderSide(
                                                    color:
                                                        controller
                                                            .selectedTime
                                                            .value
                                                            .isNotEmpty
                                                        ? customColors
                                                              .customTextFieldActiveBorderColor!
                                                        : controller
                                                              .showTOBError
                                                              .value
                                                        ? customColors
                                                              .errorColor!
                                                        : customColors
                                                              .customTextFieldBorderColor!,
                                                  ),
                                                ),
                                                color:
                                                    controller
                                                        .selectedTime
                                                        .value
                                                        .isNotEmpty
                                                    ? customColors
                                                          .customTextFieldActiveFilledColor
                                                    : controller
                                                          .showTOBError
                                                          .value
                                                    ? customColors
                                                          .customTextFieldActiveFilledColor!
                                                    : customColors
                                                          .customTextFieldFilledColor,
                                              ),
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: CustomBaseTextWidget(
                                                      title:
                                                          controller
                                                              .selectedTime
                                                              .value
                                                              .isNotEmpty
                                                          ? controller
                                                                .selectedTime
                                                                .value
                                                          : AppConstants
                                                                .timeOfBirthHintText
                                                                .tr,
                                                      titleColor:
                                                          controller
                                                              .selectedTime
                                                              .value
                                                              .isNotEmpty
                                                          ? customColors
                                                                .onBoardTitleColor
                                                          : customColors
                                                                .onBoardDescColor,
                                                      fontFamily: FontConstant
                                                          .archivoRegular,
                                                      fontSize: 16,
                                                    ),
                                                  ),
                                                  SvgPicture.asset(
                                                    ImageConstants.clockIcon,
                                                    colorFilter: ColorFilter.mode(
                                                      customColors
                                                          .onBoardTitleColor!,
                                                      BlendMode.srcIn,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Visibility(
                                            visible:
                                                controller.showTOBError.value,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    vertical: 4.0,
                                                  ),
                                              child: CustomBaseErrorTextWidget(
                                                title: AppConstants
                                                    .timeOfBirthValidText
                                                    .tr,
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: 8),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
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
                        : NehoCustomButton(
                            buttonText: AppConstants.nextText.tr,
                            isPrimary: true,
                            loading: controller.callAPILoader.value,
                            onCustomButtonTap: controller.callAPILoader.value
                                ? () {}
                                : () {
                                    controller
                                        .callCosmicCompatibilityCompareAPICalling(
                                          context: context,
                                        );
                                  },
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
}
