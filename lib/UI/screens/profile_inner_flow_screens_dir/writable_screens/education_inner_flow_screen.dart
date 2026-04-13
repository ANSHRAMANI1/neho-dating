import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import '../../../../infrastructure/commons/constants/font_constant.dart';
import '../../../common_widgets/neho_custom_button.dart';
import '../../../common_widgets/neho_custom_text_form_field.dart';
import '../../../commons/text_widgets/base/custom_base_text_widget.dart';
import 'writable_inner_flow_screens_controller.dart';

class EducationInnerFlowScreen extends GetView<WritableInnerFLowScreensController> {
  const EducationInnerFlowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<WritableInnerFLowScreensController>(
      init: Get.find<WritableInnerFLowScreensController>(),
      builder: (WritableInnerFLowScreensController controller) {
        final width = MediaQuery.of(context).size.width;
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        log("User education controller detail ===> ${controller.afterAPIUpdateProfileResponseModel.value.education?.passingYear ?? ""}");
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
                          title: AppConstants.education.tr,
                          fontSize: 32,
                          fontFamily: FontConstant.archivoBold,
                          titleColor: customColors.onBoardTitleColor,
                          height: 1.25,
                        ),

                        CustomBaseTextWidget(
                          title: AppConstants.educationDescription.tr,
                          fontSize: 18,
                          fontFamily: FontConstant.archivoRegular,
                          titleColor: customColors.onBoardDescColor,
                          height: 1.25,
                        ),
                        SizedBox(height: 8),
                        SizedBox(height: 16),
                        Form(
                          key: controller.educationFormKey,
                          autovalidateMode: controller.nameGenderFormAutoValidateMode.value,
                          child: Column(
                            children: [
                              NehoCustomTextFormField(
                                textEditingController: controller.mySchool.value,
                                hintText: AppConstants.mySchool.tr,
                                focusNode: controller.mySchoolFocusNode.value,
                                hasFocus: controller.mySchoolFocusNode.value.hasFocus,
                                customValidator: (value) {
                                  if (value != null && value.isNotEmpty) {
                                    return null;
                                  } else {
                                    return AppConstants.enterInstituteValidText.tr;
                                  }
                                },
                                textInputAction: TextInputAction.next,
                                textInputType: TextInputType.text,
                              ),

                              SizedBox(height: 8),

                              NehoCustomTextFormField(
                                textEditingController: controller.passingYear.value,
                                hintText: AppConstants.passingYear.tr,
                                focusNode: controller.passingYearFocusNode.value,
                                hasFocus: controller.passingYearFocusNode.value.hasFocus,
                                inputFormatter: [LengthLimitingTextInputFormatter(4)],
                                customValidator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return AppConstants.enterPassingYearValidText.tr;
                                  }

                                  final year = int.tryParse(value);

                                  if (year == null) {
                                    return AppConstants.enterPassingYearValidText.tr;
                                  }

                                  final currentYear = DateTime.now().year;

                                  if (year < 1970 || year > currentYear) {
                                    return "Year must be between 1950 and $currentYear";
                                  }

                                  return null;
                                },
                                textInputAction: TextInputAction.next,
                                textInputType: TextInputType.number,
                              ),

                              SizedBox(height: 8),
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
                          if (controller.educationFormKey.currentState!.validate()) {
                            controller.callUpdateProfileAPI(
                              context: context,
                              updateProfileRequestModel: {
                                "education": {
                                  "college_name": controller.mySchool.value.text.trim(),
                                  "passing_year": controller.passingYear.value.text.trim(),
                                },
                              },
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
