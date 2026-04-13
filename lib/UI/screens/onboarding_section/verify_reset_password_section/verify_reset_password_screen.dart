import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/resend_timer_button.dart';
import 'package:neho_app/UI/screens/onboarding_section/verify_reset_password_section/verify_reset_password_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/commons/behaviour/behaviour.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:otp_pin_field/otp_pin_field.dart';

class VerifyResetPasswordScreen extends GetView<VerifyResetPasswordController> {
  const VerifyResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VerifyResetPasswordController>(
      init: VerifyResetPasswordController(
        authenticationAPIRepository: Get.find(),
      ),
      builder: (VerifyResetPasswordController controller) {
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
                                  RichText(
                                    text: TextSpan(
                                      text: AppConstants.verifyCodeDescText.tr,
                                      // base text
                                      style: TextStyle(
                                        color: customColors.onBoardDescColor,
                                        fontSize: 18,
                                        fontFamily: FontConstant.archivoRegular,
                                      ),
                                      children: <TextSpan>[
                                        TextSpan(
                                          text: controller.sendCodeEmail.value,
                                          style: TextStyle(
                                            color:
                                                customColors.onBoardTitleColor,
                                            fontSize: 18,
                                            fontFamily:
                                                FontConstant.archivoRegular,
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
                              child: Column(
                                children: [
                                  OtpPinField(
                                    key: controller.otpPinKey,
                                    otpPinFieldStyle: OtpPinFieldStyle(
                                      hintText: "-",
                                      hintTextColor:
                                          customColors.onBoardDescColor!,
                                      showHintText: true,
                                      defaultFieldBackgroundColor: customColors
                                          .customTextFieldFilledColor!,
                                      defaultFieldBorderColor: customColors
                                          .customTextFieldBorderColor!,
                                      fieldBorderRadius: 16,
                                      fieldBorderWidth: 1,
                                      activeFieldBorderColor: customColors
                                          .customTextFieldActiveBorderColor!,
                                      textStyle: TextStyle(
                                        fontSize: 16,
                                        fontFamily: FontConstant.archivoRegular,
                                        color: customColors.onBoardTitleColor,
                                      ),
                                    ),
                                    otpPinFieldDecoration: OtpPinFieldDecoration
                                        .defaultPinBoxDecoration,
                                    onSubmit: (submitValue) {
                                      log("submitValue : $submitValue");
                                    },
                                    onChange: (changeValue) {
                                      log("changeValue : $changeValue");
                                      controller.addedCode.value = changeValue;
                                      controller.update();

                                      if (controller.addedCode.value.length >
                                          3) {
                                        controller.showCodeError.value = false;
                                        controller.update();
                                      }
                                    },
                                    cursorWidth: 1,
                                    fieldHeight: 68,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    fieldWidth: 68,
                                  ),
                                  Visibility(
                                    visible: controller.showCodeError.value,
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 4.0,
                                        ),
                                        child: CustomBaseTextWidget(
                                          title: AppConstants
                                              .enterValidCodeText
                                              .tr,
                                          titleColor: customColors.errorColor,
                                          fontSize: 14,
                                          fontFamily:
                                              FontConstant.archivoRegular,
                                          titleTextAlign: TextAlign.start,
                                        ),
                                      ),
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
                                  ResendTimerButton(
                                    initialSeconds: 20, // 3 minutes
                                    onResend: () {
                                      log('Resend tapped!');
                                      controller.callResendOtpAPI(
                                        context: context,
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                vertical: 16.0,
                              ),
                              child: NehoCustomButton(
                                buttonText: AppConstants.verifyCodeText.tr,
                                isPrimary: true,
                                loading: controller.apiCallLoader.value,
                                onCustomButtonTap:
                                    controller.apiCallLoader.value
                                    ? () {}
                                    : () {
                                        if (controller.addedCode.value.length <
                                            4) {
                                          log("please enter valid code");
                                          controller.showCodeError.value = true;
                                          controller.update();
                                        } else {
                                          controller.verifyCodeAPICalling(
                                            context: context,
                                          );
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
