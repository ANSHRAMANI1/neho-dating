import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/registration_response_model.dart';

class CreateAccountController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  CreateAccountController({required this.authenticationAPIRepository});

  Rx<TextEditingController> emailController = TextEditingController().obs;
  Rx<TextEditingController> passwordController = TextEditingController().obs;
  Rx<TextEditingController> confirmPasswordController =
      TextEditingController().obs;
  RxBool firebaseTokenLoader = false.obs;
  RxBool firebaseTokenAppleLoader = false.obs;
  Rx<FocusNode> emailFocusNode = FocusNode().obs;
  Rx<FocusNode> passwordFocusNode = FocusNode().obs;
  Rx<FocusNode> confirmPasswordFocusNode = FocusNode().obs;

  RxBool showPassword = false.obs;
  RxBool showConfirmPassword = false.obs;

  final GlobalKey<FormState> createAccountFormKey = GlobalKey<FormState>();

  Rx<AutovalidateMode> createAccountFormAutoValidateMode =
      AutovalidateMode.disabled.obs;

  RegistrationResponseModel? registrationResponseModel;
  Rx<RegistrationResponseModel> afterAPIRegistrationResponseModel =
      RegistrationResponseModel().obs;
  Rx<bool> apiCallLoader = false.obs;

  @override
  void onInit() {
    emailFocusNode.value.addListener(() {
      log("emailFocusNode changed: ${emailFocusNode.value.hasFocus}");
      update();
    });
    passwordFocusNode.value.addListener(() {
      log("passwordFocusNode changed: ${passwordFocusNode.value.hasFocus}");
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

  callRegisterAPICalling({required BuildContext context}) async {

    apiCallLoader.value = true;
    update();
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    String? fcmToken = await FirebaseMessaging.instance.getToken();
    log("fcmToken : $fcmToken");
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidDeviceInfo = await deviceInfo.androidInfo;


      Map<String, dynamic> signUpRequestModel = {
        "email": emailController.value.text,
        "password": passwordController.value.text,
        "confirm_password": confirmPasswordController.value.text,
        "device_info": {
          "device_id": androidDeviceInfo.id,
          "device_type": "android",
          "device_name": androidDeviceInfo.name,
          "fcm_token": fcmToken,
        },
        "current_location" : await MethodConstants.handleLocationData(),
      };

      log("signup object : ${jsonEncode(signUpRequestModel)}");

      if (context.mounted) {
        callRegisterMainAPICalling(
          context: context,
          signupRequestModel: signUpRequestModel,
        );
      }
    }
    else {
      IosDeviceInfo iosDeviceInfo = await deviceInfo.iosInfo;

      Map<String, dynamic> signUpRequestModel = {
        "email": emailController.value.text,
        "password": passwordController.value.text,
        "confirm_password": confirmPasswordController.value.text,
        "device_info": {
          "device_id": iosDeviceInfo.identifierForVendor,
          "device_type": "ios",
          "device_name": iosDeviceInfo.name,
          "fcm_token": fcmToken,
        },
        "current_location" : await MethodConstants.handleLocationData(),
      };

      log("signup object : ${jsonEncode(signUpRequestModel)}");

      if (context.mounted) {
        callRegisterMainAPICalling(
          context: context,
          signupRequestModel: signUpRequestModel,
        );
      }
    }
  }

  callRegisterMainAPICalling({required BuildContext context, required Map<String, dynamic> signupRequestModel}) async {
    apiCallLoader.value = true;
    update();
    registrationResponseModel = await authenticationAPIRepository
        .registerAuthenticateUserRepo(
          context: context,
          registerRequestModel: signupRequestModel
        );

    if (registrationResponseModel != null) {
      afterAPIRegistrationResponseModel.value = registrationResponseModel!;

      log(
        "registrationResponseModelToJson : ${registrationResponseModelToJson(afterAPIRegistrationResponseModel.value)}",
      );

      if (afterAPIRegistrationResponseModel.value.otpSent != null &&
          afterAPIRegistrationResponseModel.value.otpSent!) {
        Get.toNamed(
          RoutesConstants.verifyCodeScreen,
          arguments: afterAPIRegistrationResponseModel.value.email,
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
