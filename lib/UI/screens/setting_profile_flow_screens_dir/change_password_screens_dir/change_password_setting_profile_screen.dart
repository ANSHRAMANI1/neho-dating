import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import '../../../../infrastructure/commons/constants/app_routes.dart';
import '../../../../infrastructure/commons/constants/font_constant.dart';

import '../../../../infrastructure/commons/constants/validator_constant.dart';
import '../../../common_widgets/neho_custom_button.dart';
import '../../../common_widgets/neho_custom_text_form_field.dart';
import '../../../commons/text_widgets/base/custom_base_text_widget.dart';
import 'change_password_setting_profile_screen_controller.dart';

class ChangePasswordSettingProfileScreen extends GetView<ChangePasswordSettingProfileScreenController> {
  const ChangePasswordSettingProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChangePasswordSettingProfileScreenController>(
      init: Get.find<ChangePasswordSettingProfileScreenController>(),
      builder: (ChangePasswordSettingProfileScreenController controller) {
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
              height: double.infinity,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    (Theme.of(context).brightness == Brightness.light ? ImageConstants.noiseBgLight : ImageConstants.noiseBgDark),
                  ),
                  fit: BoxFit.cover,
                ),
                color: customColors.brandColor,
              ),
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
                          title: AppConstants.changePassword.tr,
                          fontSize: 32,
                          fontFamily: FontConstant.archivoBold,
                          titleColor: customColors.onBoardTitleColor,
                          height: 1.25,
                        ),

                        CustomBaseTextWidget(
                          title: AppConstants.changePasswordDes.tr,
                          fontSize: 18,
                          fontFamily: FontConstant.archivoRegular,
                          titleColor: customColors.onBoardDescColor,
                          height: 1.25,
                        ),
                        SizedBox(height: 8),
                        SizedBox(height: 16),
                        Form(
                          key: controller.changePasswordFormKey,
                          autovalidateMode: controller.nameGenderFormAutoValidateMode.value,
                          child: Column(
                            children: [
                              NehoCustomTextFormField(
                                textEditingController: controller.currentPassword.value,
                                hintText: AppConstants.currentPasswordHint.tr,
                                maxLine: 1,
                                prefixIconPath: ImageConstants.passwordIcon,
                                focusNode: controller.currentPasswordFocusNode.value,
                                hasFocus: controller.currentPasswordFocusNode.value.hasFocus,
                                customValidator: (value) {
                                  return ValidatorConstant.validatePassword(value: value);
                                },
                                suffixIconPath: controller.currentPasswordShow.value ? ImageConstants.showIcon : ImageConstants.hideIcon,
                                suffixIconTap: () {
                                  controller.currentPasswordShow.value = !controller.currentPasswordShow.value;
                                  controller.update();
                                },
                                obscureText: controller.currentPasswordShow.value,
                                textInputAction: TextInputAction.next,
                                textInputType: TextInputType.visiblePassword,
                              ),
                              SizedBox(height: 4),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  InkWell(onTap: () {
                                    Get.toNamed(RoutesConstants.forgotPasswordScreen);
                                  },
                                    child: CustomBaseTextWidget(
                                      title: AppConstants.forgetPassword.tr,
                                      fontSize: 14,
                                      fontFamily: FontConstant.archivoRegular,
                                      titleColor: customColors.onBoardTitleColor,
                                    ).paddingSymmetric(horizontal: 5),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),
                              NehoCustomTextFormField(
                                textEditingController: controller.createPassword.value,
                                hintText: AppConstants.createNewPassHintText.tr,
                                maxLine: 1,
                                prefixIconPath: ImageConstants.passwordIcon,
                                focusNode: controller.createPasswordFocusNode.value,
                                hasFocus: controller.createPasswordFocusNode.value.hasFocus,
                                customValidator: (value) {
                                  return ValidatorConstant.validatePassword(value: value);
                                },
                                suffixIconPath: controller.createPasswordShow.value ? ImageConstants.showIcon : ImageConstants.hideIcon,
                                suffixIconTap: () {
                                  controller.createPasswordShow.value = !controller.createPasswordShow.value;
                                  controller.update();
                                },
                                obscureText: controller.createPasswordShow.value,
                                textInputAction: TextInputAction.next,
                                textInputType: TextInputType.visiblePassword,
                              ),
                              SizedBox(height: 8),
                              NehoCustomTextFormField(
                                textEditingController: controller.confirmPassword.value,
                                hintText: AppConstants.confirmNewPassHintText.tr,
                                maxLine: 1,
                                prefixIconPath: ImageConstants.passwordIcon,
                                focusNode: controller.confirmPasswordFocusNode.value,
                                hasFocus: controller.confirmPasswordFocusNode.value.hasFocus,
                                customValidator: (value) {
                                  return ValidatorConstant.validateConfirmNewPassword(
                                    value: value,
                                    newPassword: controller.createPassword.value.text.trim(),
                                  );
                                },
                                suffixIconPath: controller.confirmPasswordShow.value ? ImageConstants.showIcon : ImageConstants.hideIcon,
                                suffixIconTap: () {
                                  controller.confirmPasswordShow.value = !controller.confirmPasswordShow.value;
                                  controller.update();
                                },
                                obscureText: controller.confirmPasswordShow.value,
                                textInputAction: TextInputAction.next,
                                textInputType: TextInputType.visiblePassword,
                              ),
                              SizedBox(height: 8),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Spacer(),
                  Obx(() {
                    return SafeArea(
                      top: false,
                      child: controller.changePasswordValid.value?

                      Obx(() {
                        return NehoCustomButton(
                          buttonText: AppConstants.changePassword.tr,
                          loading: controller.updateProfileLoader.value,
                          onCustomButtonTap: () {
                            if (controller.changePasswordFormKey.currentState!.validate()) {
                              controller.callChangePasswordAPI(context: context);
                              // Get.toNamed(RoutesConstants.passwordResetSuccessScreen);
                            }
                            // controller.callUpdateProfileAPI(context: context, updateProfileRequestModel: {"interests":controller.selectedHobbiesIndex});
                          },
                          isPrimary: true,
                        );
                      }).paddingSymmetric(vertical: 16):Container(
                        height: 56,
                        width: double.infinity,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: customColors.customTextFieldBorderColor),
                        child: CustomBaseTextWidget(
                          title: AppConstants.changePassword.tr,
                          fontSize: 16,
                          fontFamily: FontConstant.archivoMedium,
                          titleColor: customColors.onBoardDescColor,
                        ),
                      ).paddingSymmetric(vertical: 16),
                    );
                  }),
                ],
              ).paddingSymmetric(horizontal: 16),
            ),
          ),
        );
      },
    );
  }
}
