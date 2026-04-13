import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/registration_response_model.dart';

import '../../../../infrastructure/commons/constants/app_constants.dart';

class ForgetpasswordScreenController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  ForgetpasswordScreenController({required this.authenticationAPIRepository});

  Rx<TextEditingController> emailController = TextEditingController().obs;
  Rx<FocusNode> emailFocusNode = FocusNode().obs;

  final GlobalKey<FormState> forgotPasswordFormKey = GlobalKey<FormState>();

  Rx<AutovalidateMode> forgotPasswordFormAutoValidateMode =
      AutovalidateMode.disabled.obs;

  RegistrationResponseModel? registrationResponseModel;
  Rx<RegistrationResponseModel> afterAPIRegistrationResponseModel =
      RegistrationResponseModel().obs;
  RxBool apiCallLoader = false.obs;

  @override
  void onInit() {
    emailFocusNode.value.addListener(() {
      log("emailFocusNode changed: ${emailFocusNode.value.hasFocus}");
      update();
    });
    update();
    super.onInit();
  }

  callForgotPasswordAPI({required BuildContext context}) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    apiCallLoader.value = true;
    update();
    registrationResponseModel = await authenticationAPIRepository
        .forgotPasswordSendCodeRepo(
          context: Get.context!,
          forgotPasswordSendCodeRequestModel: {
            "email": emailController.value.text,
          },
        );

    if (registrationResponseModel != null) {
      afterAPIRegistrationResponseModel.value = registrationResponseModel!;

      log(
        "registrationResponseModelToJson : ${registrationResponseModelToJson(afterAPIRegistrationResponseModel.value)}",
      );

      if (afterAPIRegistrationResponseModel.value.otpSent != null &&
          afterAPIRegistrationResponseModel.value.otpSent!) {
        if (context.mounted) {
          MethodConstants.showCustomToastNotification(
            message: AppConstants.otpSentSuccessText.tr,
            status: 0,
            title: AppConstants.successText.tr,
            toastColor: customColors.successColor!,
            context: context,
          );
        }
        Get.toNamed(
          RoutesConstants.verifyResetPasswordScreen,
          arguments: emailController.value.text,
        );
      }
      apiCallLoader.value = false;
      update();
    } else {
      apiCallLoader.value = false;
      update();
    }
  }
}
