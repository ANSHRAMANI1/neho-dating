import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

import '../../../../infrastructure/commons/constants/app_constants.dart';

class ChangePasswordController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  ChangePasswordController({required this.authenticationAPIRepository});

  Rx<TextEditingController> newPasswordController = TextEditingController().obs;
  Rx<TextEditingController> confirmPasswordController =
      TextEditingController().obs;

  Rx<FocusNode> newPasswordFocusNode = FocusNode().obs;
  Rx<FocusNode> confirmPasswordFocusNode = FocusNode().obs;

  RxBool showNewPassword = false.obs;
  RxBool showConfirmPassword = false.obs;

  final GlobalKey<FormState> changePasswordFormKey = GlobalKey<FormState>();

  Rx<AutovalidateMode> changePasswordFormAutoValidateMode =
      AutovalidateMode.disabled.obs;

  RxMap<String, dynamic> changePasswordResponseArguments =
      <String, dynamic>{}.obs;

  RxString email = "".obs;
  RxString resetToken = "".obs;
  RxBool apiCallLoader = false.obs;

  RxMap<String, dynamic> afterAPIResetPasswordResponseModel =
      <String, dynamic>{}.obs;
  Map<String, dynamic>? resetPasswordResponseModel;

  @override
  void onInit() {
    if (Get.arguments != null) {
      if (Get.arguments is Map<String, dynamic>) {
        changePasswordResponseArguments.value = Get.arguments;
        email.value = changePasswordResponseArguments["email"];
        resetToken.value = changePasswordResponseArguments["reset_token"];
        update();
      }
    }

    newPasswordFocusNode.value.addListener(() {
      log(
        "newPasswordFocusNode changed: ${newPasswordFocusNode.value.hasFocus}",
      );
      update();
    });
    confirmPasswordFocusNode.value.addListener(() {
      log(
        "confirmPasswordFocusNode changed: ${confirmPasswordFocusNode.value.hasFocus}",
      );
      update();
    });
    update();
    super.onInit();
  }

  callResetPasswordAPI({required BuildContext context}) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    apiCallLoader.value = true;
    update();

    resetPasswordResponseModel = await authenticationAPIRepository
        .resetPasswordCallRepo(
          context: Get.context!,
          resetPasswordRequestModel: {
            "email": email.value,
            "reset_token": resetToken.value,
            "new_password": newPasswordController.value.text,
            "confirm_password": confirmPasswordController.value.text,
          },
        );

    if (resetPasswordResponseModel != null) {
      afterAPIResetPasswordResponseModel.value = resetPasswordResponseModel!;

      log(
        "verifyOtpResponseModelToJson : ${jsonEncode(afterAPIResetPasswordResponseModel)}",
      );

      if (afterAPIResetPasswordResponseModel["message"] != null &&
          afterAPIResetPasswordResponseModel["message"]!.isNotEmpty && afterAPIResetPasswordResponseModel["message"].startsWith("Password reset successfully")) {

        if (context.mounted) {
          MethodConstants.showCustomToastNotification(
            message: AppConstants.changePasswordSuccess.tr,
            status: 0,
            title: AppConstants.successText.tr,
            toastColor: customColors.successColor!,
            context: context,
          );
        }

        Get.toNamed(RoutesConstants.resetPasswordSuccessScreen);
      }
      apiCallLoader.value = false;
      update();
    } else {
      apiCallLoader.value = false;
      update();
    }
  }
}
