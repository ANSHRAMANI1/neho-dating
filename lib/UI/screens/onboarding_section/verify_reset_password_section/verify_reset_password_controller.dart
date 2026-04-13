import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/resend_otp_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/verify_reset_otp_response_model.dart';
import 'package:otp_pin_field/otp_pin_field.dart';

import '../../../../infrastructure/commons/constants/app_constants.dart';

class VerifyResetPasswordController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  VerifyResetPasswordController({required this.authenticationAPIRepository});

  final GlobalKey<OtpPinFieldState> otpPinKey = GlobalKey<OtpPinFieldState>();
  RxString sendCodeEmail = "".obs;

  RxString addedCode = "".obs;
  RxBool showCodeError = false.obs;

  ResendOtpResponseModel? resendOtpResponseModel;
  Rx<ResendOtpResponseModel> afterAPIResendOtpResponseModel =
      ResendOtpResponseModel().obs;

  VerifyOtpResponseModel? verifyOtpResponseModel;
  Rx<VerifyOtpResponseModel> afterAPIVerifyOtpResponseModel =
      VerifyOtpResponseModel().obs;
  RxBool apiCallLoader = false.obs;

  @override
  void onInit() {
    if (Get.arguments != null && (Get.arguments is String)) {
      if (Get.arguments.isNotEmpty) {
        sendCodeEmail.value = Get.arguments;
      }
    }
    update();
    super.onInit();
  }

  verifyCodeAPICalling({required BuildContext context}) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    apiCallLoader.value = true;
    update();
    verifyOtpResponseModel = await authenticationAPIRepository
        .verifyResetOTPCodeRepo(
          context: context,
          verifyResetOTPCodeRequestModel: {
            "email": sendCodeEmail.value,
            "otp_code": addedCode.value,
          },
        );

    if (verifyOtpResponseModel != null) {
      afterAPIVerifyOtpResponseModel.value = verifyOtpResponseModel!;

      log(
        "verifyOtpResponseModelToJson : ${verifyOtpResponseModelToJson(afterAPIVerifyOtpResponseModel.value)}",
      );

      if (afterAPIVerifyOtpResponseModel.value.resetToken != null &&
          afterAPIVerifyOtpResponseModel.value.resetToken!.isNotEmpty) {
        if (context.mounted) {
          MethodConstants.showCustomToastNotification(
            message: AppConstants.emailVerifyText.tr,
            status: 0,
            title: AppConstants.successText.tr,
            toastColor: customColors.successColor!,
            context: context,
          );
        }

        Get.toNamed(
          RoutesConstants.changePasswordScreen,
          arguments: {
            "email": sendCodeEmail.value,
            "reset_token": afterAPIVerifyOtpResponseModel.value.resetToken,
          },
        );
      }
      apiCallLoader.value = false;
      update();
    } else {
      apiCallLoader.value = false;
      update();
    }
  }

  callResendOtpAPI({required BuildContext context}) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    apiCallLoader.value = true;
    update();
    resendOtpResponseModel = await authenticationAPIRepository
        .resendOTPCodeRepo(
          context: context,
          resendOTPCodeRequestModel: {
            "email": sendCodeEmail.value,
            "purpose": "password_reset",
          },
        );

    if (resendOtpResponseModel != null) {
      afterAPIResendOtpResponseModel.value = resendOtpResponseModel!;

      log(
        "resendOtpResponseModelToJson : ${resendOtpResponseModelToJson(afterAPIResendOtpResponseModel.value)}",
      );

      if (afterAPIResendOtpResponseModel.value.message!.startsWith("OTP resent successfully")) {
        if (context.mounted) {
          MethodConstants.showCustomToastNotification(
            message: AppConstants.otoResendText.tr,
            status: 0,
            title: AppConstants.successText.tr,
            toastColor: customColors.successColor!,
            context: context,
          );
        }
      }
      apiCallLoader.value = false;
      update();
    } else {
      apiCallLoader.value = false;
      update();
    }
  }
}
