import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:google_places_autocomplete_text_field/google_places_autocomplete_text_field.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';

import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

import '../../../../infrastructure/commons/constants/apis/api_constant.dart';
import '../../../../infrastructure/commons/constants/font_constant.dart';

import '../../../common_widgets/neho_custom_button.dart';
import '../../../commons/text_widgets/base/custom_base_text_widget.dart';
import 'writable_inner_flow_screens_controller.dart';

class LocationInnerFlowScreen extends GetView<WritableInnerFLowScreensController> {
  const LocationInnerFlowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<WritableInnerFLowScreensController>(
      init: Get.find<WritableInnerFLowScreensController>(),
      builder: (WritableInnerFLowScreensController controller) {
        final width = MediaQuery.of(context).size.width;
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

            child: Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(color: customColors.brandColor),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: MediaQuery.of(context).padding.top),
                  Container(
                    alignment: Alignment.centerLeft,
                    width: MediaQuery.of(context).size.width,
                    height: 72,
                    child: NehoCustomGlassEffectButton(
                      onTap: () {
                        Get.back();
                      },
                      imagePath: ImageConstants.backIcon,
                    ),
                  ),
                  SizedBox(
                    width: width,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 8),
                        CustomBaseTextWidget(
                          title: AppConstants.location.tr,
                          fontSize: 32,
                          fontFamily: FontConstant.archivoBold,
                          titleColor: customColors.onBoardTitleColor,
                          height: 1.25,
                        ),

                        CustomBaseTextWidget(
                          title: AppConstants.locationDescription.tr,
                          fontSize: 18,
                          fontFamily: FontConstant.archivoRegular,
                          titleColor: customColors.onBoardDescColor,
                          height: 1.25,
                        ),
                        SizedBox(height: 8),
                        SizedBox(height: 16),
                        Form(
                          key: controller.locationFormKey,
                          autovalidateMode: controller.nameGenderFormAutoValidateMode.value,
                          child: Column(
                            children: [
                              GooglePlacesAutoCompleteTextFormField(
                                textEditingController: controller.myLocation.value,
                                config: GoogleApiConfig(
                                  apiKey: APIConstant.apiKey,
                                  fetchPlaceDetailsWithCoordinates: true,
                                  debounceTime: 400,
                                  placeTypeRestriction: PlaceType.city,
                                ),
                                validator: (value) {
                                  if (value!.isEmpty || controller.placeLat == null || controller.placeLong == null) {
                                    return "Please select place from suggestions";
                                  } else {
                                    return null;
                                  }
                                },
                                onPredictionWithCoordinatesReceived: (prediction) {
                                  log("Coordinates: (${prediction.lat},${prediction.lng})");
                                  controller.placeLat = double.parse(prediction.lat!);
                                  controller.placeLong = double.parse(prediction.lng!);
                                  controller.update();
                                },
                                onSuggestionClicked: (prediction) {
                                  log("Clicked Coordinates: (${prediction.lat},${prediction.lng})");
                                  controller.myLocation.value.text = prediction.description!;
                                  controller.myLocation.value.selection = TextSelection.fromPosition(
                                    TextPosition(offset: prediction.description!.length),
                                  );
                                },
                                predictionsStyle: TextStyle(color: customColors.onBoardDescColor),
                                style: TextStyle(color: customColors.customTextFieldPrefixIconColor),
                                decoration: InputDecoration(
                                  suffixIcon: InkWell(
                                    onTap: () {
                                      controller.myLocation.value.clear();
                                      // 🔥 Close keyboard
                                      FocusScope.of(Get.context!).unfocus();
                                      controller.update();
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16),
                                      child: SizedBox(
                                        child: SvgPicture.asset(
                                          ImageConstants.closeWhiteIcon,
                                          colorFilter: ColorFilter.mode(customColors.customTextFieldPrefixIconColor!, BlendMode.srcIn),
                                        ),
                                      ),
                                    ),
                                  ),
                                  prefixIcon: Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16),
                                    child: SizedBox(
                                      child: SvgPicture.asset(
                                        ImageConstants.searchIcon,
                                        colorFilter: ColorFilter.mode(customColors.customTextFieldPrefixIconColor!, BlendMode.srcIn),
                                      ),
                                    ),
                                  ),
                                  hintText: AppConstants.locationHint.tr,
                                  errorStyle: TextStyle(color: customColors.errorColor, fontSize: 14, fontFamily: FontConstant.archivoRegular),
                                  hintStyle: TextStyle(color: customColors.customTextFieldHintTextColor),
                                  filled: true,
                                  fillColor: controller.myLocationFocusNode.value.hasFocus
                                      ? customColors.customTextFieldActiveFilledColor
                                      : customColors.customTextFieldFilledColor,
                                  contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(16)),
                                    borderSide: BorderSide(width: 1, color: customColors.customTextFieldBorderColor!),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(16)),
                                    borderSide: BorderSide(width: 1, color: customColors.customTextFieldBorderColor!),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(16)),
                                    borderSide: BorderSide(width: 1, color: customColors.customTextFieldActiveBorderColor!),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(16)),
                                    borderSide: BorderSide(width: 1, color: customColors.errorColor!),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(16)),
                                    borderSide: BorderSide(width: 1, color: customColors.errorColor!),
                                  ),
                                ),
                              ),
                              SizedBox(height: 24),

                              // SizedBox(
                              //   height: 320,
                              //   child: ListView.builder(padding: EdgeInsets.zero,
                              //     itemCount: controller.filteredCityList.length,
                              //       itemBuilder: (context, index) {
                              //         final city = controller.filteredCityList[index];
                              //         final isSelected = controller.selectedCityName.value == city;
                              //
                              //         return InkWell(
                              //           onTap: () {
                              //             controller.myLocation.value.text = city;
                              //             controller.selectedCityName.value = city;
                              //             controller.update();
                              //           },
                              //
                              //             child: Column(
                              //               children: [
                              //                 Row(
                              //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              //                   children: [
                              //                     CustomBaseTextWidget(
                              //                       title: city,
                              //                       fontSize: 16,
                              //                       fontFamily: FontConstant.archivoMedium,
                              //                       titleColor: customColors.onBoardTitleColor,
                              //                       height: 1.25,
                              //                     ),
                              //
                              //                     Container(
                              //                       width: 20,
                              //                       height: 20,
                              //                       decoration: BoxDecoration(
                              //                         shape: BoxShape.circle,
                              //                         border: Border.all(
                              //                           color: isSelected
                              //                               ? customColors.onBoardTitleColor!
                              //                               : customColors.customTextFieldBorderColor!,
                              //                           width: isSelected ? 6 : 1,
                              //                         ),
                              //                       ),
                              //                     ),
                              //                   ],
                              //                 ).paddingSymmetric(vertical: 10),
                              //                 controller.filteredCityList.length==1
                              //                     ?SizedBox():Divider(color: customColors.onBoardDescColor,)
                              //               ],
                              //             ),
                              //
                              //         );
                              //       }
                              //
                              //   ),
                              // )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Spacer(),

                  SafeArea(
                    child: Obx(() {
                      return NehoCustomButton(
                        buttonText: AppConstants.save.tr,
                        loading: controller.updateProfileLoader.value,
                        onCustomButtonTap: () {
                          if (controller.locationFormKey.currentState!.validate()) {
                            controller.callUpdateProfileAPI(
                              context: context,
                              updateProfileRequestModel: {"current_location":{
                                "longitude": controller.placeLong,
                                "latitude": controller.placeLat,
                                "location": controller.myLocation.value.text.trim()
                              }},
                            );
                          }
                        },
                        isPrimary: true,
                      );
                    }).paddingSymmetric(vertical: 16),
                  ),
                ],
              ).paddingSymmetric(horizontal: 16),
            ),
          ),
        );
      },
    );
  }
}
