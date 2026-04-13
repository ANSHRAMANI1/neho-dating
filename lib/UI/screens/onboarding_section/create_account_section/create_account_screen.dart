import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_text_form_field.dart';
import 'package:neho_app/UI/commons/behaviour/behaviour.dart';
import 'package:neho_app/UI/screens/onboarding_section/login_section/login_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/onboarding_section/create_account_section/create_account_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/validator_constant.dart';

class CreateAccountScreen extends GetView<CreateAccountController> {
  const CreateAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CreateAccountController>(
      init: CreateAccountController(authenticationAPIRepository: Get.find()),
      builder: (CreateAccountController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        final loginController = LoginController.to;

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
                                  SizedBox(
                                    width: 40,
                                    height: 40,
                                    child: Image.asset(
                                      ImageConstants.appBarLogo,
                                    ),
                                  ),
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
                                    title: AppConstants.createAccountText.tr,
                                    fontSize: 32,
                                    fontFamily: FontConstant.archivoBold,
                                    titleColor: customColors.onBoardTitleColor,
                                    height: 1.25,
                                  ),
                                  CustomBaseTextWidget(
                                    title:
                                        AppConstants.createAccountDescText.tr,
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
                                key: controller.createAccountFormKey,
                                autovalidateMode: controller
                                    .createAccountFormAutoValidateMode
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
                                      textInputAction: TextInputAction.next,
                                      textInputType: TextInputType.emailAddress,
                                      focusNode:
                                          controller.emailFocusNode.value,
                                      hasFocus: controller
                                          .emailFocusNode
                                          .value
                                          .hasFocus,
                                    ),
                                    SizedBox(height: 8),
                                    NehoCustomTextFormField(
                                      textEditingController:
                                          controller.passwordController.value,
                                      hintText:
                                          AppConstants.enterYourPasswordText.tr,
                                      prefixIconPath:
                                          ImageConstants.passwordIcon,
                                      suffixIconPath:
                                          controller.showPassword.value
                                          ? ImageConstants.showIcon
                                          : ImageConstants.hideIcon,
                                      suffixIconTap: () {
                                        controller.showPassword.value =
                                            !controller.showPassword.value;
                                        controller.update();
                                      },maxLine: 1,
                                      obscureText:
                                          controller.showPassword.value,
                                      customValidator: (value) {
                                        return ValidatorConstant.validatePassword(
                                          value: value,
                                        );
                                      },
                                      textInputType:
                                          TextInputType.visiblePassword,
                                      focusNode:
                                          controller.passwordFocusNode.value,
                                      hasFocus: controller
                                          .passwordFocusNode
                                          .value
                                          .hasFocus,
                                    ),
                                    SizedBox(height: 8),
                                    NehoCustomTextFormField(
                                      textEditingController: controller
                                          .confirmPasswordController
                                          .value,
                                      hintText:
                                          AppConstants.confirmYourPassText.tr,
                                      prefixIconPath:
                                          ImageConstants.passwordIcon,
                                      suffixIconPath:
                                          controller.showConfirmPassword.value
                                          ? ImageConstants.showIcon
                                          : ImageConstants.hideIcon,maxLine: 1,
                                      suffixIconTap: () {
                                        controller.showConfirmPassword.value =
                                            !controller
                                                .showConfirmPassword
                                                .value;
                                        controller.update();
                                      },
                                      obscureText:
                                          controller.showConfirmPassword.value,
                                      customValidator: (value) {
                                        return ValidatorConstant.validateConfirmNewPassword(
                                          value: value,
                                          newPassword: controller
                                              .passwordController
                                              .value
                                              .text,
                                        );
                                      },
                                      textInputType:
                                          TextInputType.visiblePassword,
                                      focusNode: controller
                                          .confirmPasswordFocusNode
                                          .value,
                                      hasFocus: controller
                                          .confirmPasswordFocusNode
                                          .value
                                          .hasFocus,
                                    ),
                                    SizedBox(height: 8),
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
                                buttonText: AppConstants.continueText.tr,
                                isPrimary: true,
                                loading: controller.apiCallLoader.value,
                                onCustomButtonTap:
                                    controller.apiCallLoader.value
                                    ? () {}
                                    : () {
                                        if (controller
                                            .createAccountFormKey
                                            .currentState!
                                            .validate()) {
                                          log("value is Okay");
                                          controller.callRegisterAPICalling(
                                            context: context,
                                          );
                                        } else {
                                          controller
                                              .createAccountFormAutoValidateMode
                                              .value = AutovalidateMode
                                              .onUserInteraction;
                                          controller.update();
                                        }
                                      },
                              ),
                            ),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                vertical: 4.0,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Container(
                                      height: 2,
                                      width: double.infinity,
                                      color: customColors
                                          .customTextFieldBorderColor,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0,
                                    ),
                                    child: CustomBaseTextWidget(
                                      title: AppConstants.orText.tr,
                                      titleColor: customColors.onBoardDescColor,
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      height: 2,
                                      width: double.infinity,
                                      color: customColors
                                          .customTextFieldBorderColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                vertical: 16.0,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: NehoCustomButton(
                                      /*buttonText:
                                          AppConstants.loginWithGoogleText.tr,*/
                                      iconWidget: SvgPicture.asset(
                                        ImageConstants.googleIcon,
                                      ),
                                      onCustomButtonTap: () async {
                                        controller.firebaseTokenLoader.value=true;
                                        controller.update();
                                        await loginController.callGoogleLogin(
                                          context: context,
                                        );
                                        controller.firebaseTokenLoader.value=false;
                                        controller.update();
                                      },loading: controller.firebaseTokenLoader.value,loaderColor: customColors.onBoardDescColor,
                                    ),
                                  ),
                                  SizedBox(width: 16),
                                  Expanded(
                                    child: NehoCustomButton(
                                      /*buttonText:
                                          AppConstants.loginWithAppleText.tr,*/
                                      iconWidget: SvgPicture.asset(
                                        ImageConstants.appleIcon,
                                        colorFilter: ColorFilter.mode(
                                          customColors.onBoardTitleColor!,
                                          BlendMode.srcIn,
                                        ),
                                      ),
                                      onCustomButtonTap: () async {
                                        controller.firebaseTokenAppleLoader.value=true;
                                        controller.update();
                                       await loginController.callAppleLogin(
                                          context: context,
                                        );
                                        controller.firebaseTokenAppleLoader.value=false;
                                        controller.update();
                                      },loading: controller.firebaseTokenAppleLoader.value,loaderColor: customColors.onBoardDescColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                vertical: 16.0,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CustomBaseTextWidget(
                                    title:
                                        AppConstants.alreadyHaveAccountText.tr,
                                    titleColor: customColors.onBoardDescColor,
                                    fontSize: 14,
                                    fontFamily: FontConstant.archivoRegular,
                                  ),
                                  CustomInkWell(
                                    onTap: () {
                                      Get.offAllNamed(
                                        RoutesConstants.loginScreen,
                                      );
                                    },
                                    child: CustomBaseTextWidget(
                                      title: AppConstants.loginText.tr,
                                      titleColor:
                                          customColors.onBoardTitleColor,
                                      fontSize: 14,
                                      fontFamily: FontConstant.archivoMedium,
                                    ),
                                  ),
                                ],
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
