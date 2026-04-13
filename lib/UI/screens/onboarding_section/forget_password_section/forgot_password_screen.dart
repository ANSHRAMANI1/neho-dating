import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_text_form_field.dart';
import 'package:neho_app/UI/commons/behaviour/behaviour.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/onboarding_section/forget_password_section/forgot_password_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/validator_constant.dart';

class ForgetPasswordScreen extends GetView<ForgetpasswordScreenController> {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ForgetpasswordScreenController>(
      init: ForgetpasswordScreenController(authenticationAPIRepository: Get.find()),
      builder: (ForgetpasswordScreenController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return Scaffold(
          backgroundColor: customColors.brandColor,
          body: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  Theme.of(context).brightness == Brightness.light
                      ? ImageConstants.noiseBgLight
                      : ImageConstants.noiseBgDark,
                ),
              ),
            ),
            child: Column(
              children: [
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.width * 0.75,
                  color: customColors.loginUpperBgColor,
                  child: Stack(
                    children: [
                      Image.asset(
                        Theme.of(context).brightness ==
                                Brightness.light
                            ? ImageConstants.lightOnboardBg
                            : ImageConstants.darkOnboardBg,
                      ),
                      Column(
                        children: [
                          SizedBox(height: MediaQuery.of(context).padding.top),
                          SizedBox(
                            width: MediaQuery.of(context).size.width,
                            height: 72,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16.0,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  NehoCustomGlassEffectButton(
                                    onTap: () {
                                      Get.back();
                                    },
                                  ),
                                  /*CustomInkWell(
                                    onTap: () {
                                      Get.back();
                                    },
                                    child: SizedBox(
                                      width: 48,
                                      height: 40,
                                      child: SvgPicture.asset(
                                        ImageConstants.navbarBackArrow,
                                        colorFilter: ColorFilter.mode(customColors.onBoardTitleColor!, BlendMode.srcIn),
                                      ),
                                    ),
                                  ),*/
                                ],
                              ),
                            ),
                          ),
                          Expanded(child: Container()),
                          SizedBox(
                            width: MediaQuery.of(context).size.width,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16.0,
                                vertical: 24.0,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomBaseTextWidget(
                                    title:
                                        AppConstants.forgetPasswordTitleText.tr,
                                    fontSize: 32,
                                    fontFamily: FontConstant.archivoBold,
                                    titleColor: customColors.onBoardTitleColor,
                                    height: 1.25,
                                  ),
                                  CustomBaseTextWidget(
                                    title:
                                        AppConstants.forgetPasswordDescText.tr,
                                    fontSize: 18,
                                    fontFamily: FontConstant.archivoRegular,
                                    titleColor: customColors.onBoardDescColor,
                                    height: 1.25,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ScrollConfiguration(
                    behavior: MyBehavior(),
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 24.0,
                          horizontal: 16.0,
                        ),
                        child: Column(
                          children: [
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                vertical: 16.0,
                              ),
                              child: Form(
                                key: controller.forgotPasswordFormKey,
                                autovalidateMode: controller
                                    .forgotPasswordFormAutoValidateMode
                                    .value,
                                child: Column(
                                  children: [
                                    NehoCustomTextFormField(
                                      textEditingController:
                                          controller.emailController.value,
                                      hintText:
                                          AppConstants.enterYourEmailText.tr,
                                      prefixIconPath: ImageConstants.emailIcon,
                                      customValidator: (value) {
                                        return ValidatorConstant.validateEmail(
                                          value: value,
                                        );
                                      },
                                      textInputType: TextInputType.emailAddress,
                                      focusNode:
                                          controller.emailFocusNode.value,
                                      hasFocus: controller
                                          .emailFocusNode
                                          .value
                                          .hasFocus,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                vertical: 16.0,
                              ),
                              child: NehoCustomButton(
                                buttonText: AppConstants.sendCodeText.tr,
                                isPrimary: true,
                                loading: controller.apiCallLoader.value,
                                onCustomButtonTap:
                                    controller.apiCallLoader.value
                                    ? () {}
                                    : () {
                                        if (controller
                                            .forgotPasswordFormKey
                                            .currentState!
                                            .validate()) {
                                          log("value is Okay");
                                          controller.callForgotPasswordAPI(context: context);
                                        } else {
                                          controller
                                              .forgotPasswordFormAutoValidateMode
                                              .value = AutovalidateMode
                                              .onUserInteraction;
                                          controller.update();
                                        }
                                      },
                              ),
                            ),
                          ],
                        ),
                      ),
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
