import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_text_form_field.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_main_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/validator_constant.dart';

class NameGenderScreen extends StatelessWidget {
  const NameGenderScreen({super.key});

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
                        title: AppConstants.profileSetupTitleText.tr,
                        fontSize: 32,
                        fontFamily: FontConstant.archivoBold,
                        titleColor: customColors.onBoardTitleColor,
                        height: 1.25,
                      ),
                      CustomBaseTextWidget(
                        title: AppConstants.profileSetupDescText.tr,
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
                  autovalidateMode:
                      controller.nameGenderFormAutoValidateMode.value,
                  child: Column(
                    children: [
                      NehoCustomTextFormField(
                        textEditingController: controller.nameController.value,
                        hintText: AppConstants.enterNameHintText.tr,
                        focusNode: controller.nameFocusNode.value,
                        hasFocus: controller.nameFocusNode.value.hasFocus,
                        customValidator: (value) {
                          if (value != null && value.isNotEmpty) {
                            return null;
                          } else {
                            return AppConstants.enterNameValidText.tr;
                          }
                        },
                        textInputAction: TextInputAction.next,
                        textInputType: TextInputType.text,
                      ),
                      SizedBox(height: 8),
                      NehoCustomTextFormField(
                        textEditingController:
                            controller.userNameController.value,
                        hintText: AppConstants.enterUserNameHintText.tr,
                        focusNode: controller.userNameFocusNode.value,
                        hasFocus: controller.userNameFocusNode.value.hasFocus,
                        customValidator: (value) {
                          return ValidatorConstant.validateUserName(
                            value: value,
                          );
                        },
                        textInputType: TextInputType.text,
                      ),
                      SizedBox(height: 8),
                      SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomBaseTextWidget(
                              title: AppConstants.selectGenderText.tr,
                              titleColor: controller.showGenderError.value
                                  ? customColors.errorColor
                                  : customColors.onBoardTitleColor,
                              fontSize: 16,
                              fontFamily: FontConstant.archivoMedium,
                            ),
                            SizedBox(height: 8),
                            Column(
                              children: List<Widget>.generate(
                                controller.genderModelList.length,
                                (index) {
                                  GenderModel genderModel = controller
                                      .genderModelList
                                      .elementAt(index);
                                  return CustomInkWell(
                                    onTap: () {
                                      controller.selectedGenderIndex.value =
                                          index;
                                      controller.showGenderError.value = false;
                                      controller.update();
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      margin: const EdgeInsets.only(bottom: 8),
                                      height: 56,
                                      decoration: ShapeDecoration(
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadiusGeometry.all(
                                                Radius.circular(16.0),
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
                                        padding: const EdgeInsets.symmetric(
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
                                                title: genderModel.genderText.tr,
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
                                                fontFamily:
                                                    FontConstant.archivoRegular,
                                              ),
                                            ),
                                            SizedBox(width: 8),

                                            Container(
                                              width: 20,
                                              height: 20,
                                              decoration: BoxDecoration(
                                                color: Colors.transparent,
                                                shape: BoxShape.circle,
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
