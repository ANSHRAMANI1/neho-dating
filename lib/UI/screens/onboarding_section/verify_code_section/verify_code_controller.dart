import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/resend_otp_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';
import 'package:otp_pin_field/otp_pin_field.dart';

import '../../../../infrastructure/commons/constants/app_constants.dart';

class VerifyCodeController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  VerifyCodeController({required this.authenticationAPIRepository});

  Rx<TextEditingController> otpController = TextEditingController().obs;

  final GlobalKey<OtpPinFieldState> otpPinKey = GlobalKey<OtpPinFieldState>();
  RxString sendCodeEmail = "".obs;

  RxString addedCode = "".obs;
  RxBool showCodeError = false.obs;

  ResendOtpResponseModel? resendOtpResponseModel;
  Rx<ResendOtpResponseModel> afterAPIResendOtpResponseModel =
      ResendOtpResponseModel().obs;

  LoginResponseModel? loginResponseModel;
  Rx<LoginResponseModel> afterAPICallLoginResponseModel =
      LoginResponseModel().obs;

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

  callVerifyCodeAPI({required BuildContext context}) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    apiCallLoader.value = true;
    update();
    loginResponseModel = await authenticationAPIRepository
        .verifyOTPCodeRepo(
      context: context,
      verifyOTPCodeRequestModel: {
        "email": sendCodeEmail.value,
        "otp_code": addedCode.value,
      },
    );

    if (loginResponseModel != null) {
      afterAPICallLoginResponseModel.value = loginResponseModel!;
      if (afterAPICallLoginResponseModel.value.user != null) {

        await SharedPreferenceService.saveUserDetail(
          userDataModelToJson(afterAPICallLoginResponseModel.value.user!),
        );
        await SharedPreferenceService.saveLoggedIn(true);
        await SharedPreferenceService.saveRefreshToken(
          afterAPICallLoginResponseModel.value.refreshToken!,
        );
        await SharedPreferenceService.saveAuthToken(
          afterAPICallLoginResponseModel.value.accessToken!,
        );
        if (!(afterAPICallLoginResponseModel.value.user!.profileCompleted!)) {
          if (context.mounted) {
            MethodConstants.showCustomToastNotification(
              message: AppConstants.accountRegisterSuccessText.tr,
              status: 0,
              title: AppConstants.successText.tr,
              toastColor: customColors.successColor!,
              context: context,
            );
          }
          Get.toNamed(RoutesConstants.profileSetupMainScreen);
        } else {
          Get.offAllNamed(RoutesConstants.homeNavigationScreen);
        }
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
        "purpose": "registration",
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
