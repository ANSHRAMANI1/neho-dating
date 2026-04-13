import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

import '../../../../infrastructure/commons/constants/app_constants.dart';
import '../../../../infrastructure/commons/constants/app_routes.dart';
import '../../../../infrastructure/commons/constants/method_constants.dart';
import '../../../common_widgets/neho_app_theme.dart';



class ChangePasswordSettingProfileScreenController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  ChangePasswordSettingProfileScreenController({required this.authenticationAPIRepository});
  @override
  void onInit() {
    currentPassword.value.addListener(validatePasswordForm);
    createPassword.value.addListener(validatePasswordForm);
    confirmPassword.value.addListener(validatePasswordForm);
    // filteredCityList.assignAll(cityList);
    //
    //  myLocation.value.addListener(() {
    //     filterCities(myLocation.value.text);
    //   });
    super.onInit();
  }
  void validatePasswordForm() {
    final oldPass = currentPassword.value.text.trim();
    final newPass = createPassword.value.text.trim();
    final confirmPass = confirmPassword.value.text.trim();

    changePasswordValid.value =
        oldPass.isNotEmpty &&
            newPass.isNotEmpty &&
            confirmPass.isNotEmpty &&
            (newPass == confirmPass);
  }


  Rx<TextEditingController> currentPassword = TextEditingController().obs;
  Rx<TextEditingController> createPassword = TextEditingController().obs;
  Rx<TextEditingController> confirmPassword = TextEditingController().obs;




  Rx<FocusNode> currentPasswordFocusNode = FocusNode().obs;
  Rx<FocusNode> createPasswordFocusNode = FocusNode().obs;
  Rx<FocusNode> confirmPasswordFocusNode = FocusNode().obs;


  final GlobalKey<FormState> changePasswordFormKey = GlobalKey<FormState>();

  Rx<AutovalidateMode> nameGenderFormAutoValidateMode = AutovalidateMode.disabled.obs;
  RxBool updateProfileLoader = false.obs;
  RxBool currentPasswordShow = false.obs;
  RxBool createPasswordShow = false.obs;
  RxBool confirmPasswordShow = false.obs;
  RxBool changePasswordValid = false.obs;

  RxBool apiCallLoader = false.obs;

  RxMap<String, dynamic> afterAPIResetPasswordResponseModel =
      <String, dynamic>{}.obs;
  Map<String, dynamic>? resetPasswordResponseModel;
  RxMap<String, dynamic> afterAPILogOutResponseModel =
      <String, dynamic>{}.obs;
  Map<String, dynamic>? logOutResponseModel;
  callChangePasswordAPI({required BuildContext context}) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    apiCallLoader.value = true;
    updateProfileLoader.value = true;
    update();

    resetPasswordResponseModel = await authenticationAPIRepository
        .changePasswordCallRepo(
      context: context,
      changePasswordRequestModel: {
        "current_password": currentPassword.value.text.trim(),
        "new_password": confirmPassword.value.text.trim(), },
    );

    if (resetPasswordResponseModel != null) {
      afterAPIResetPasswordResponseModel.value = resetPasswordResponseModel!;

      log(
        "changePasswordResponseModelToJson : ${jsonEncode(afterAPIResetPasswordResponseModel)}",
      );

      if (afterAPIResetPasswordResponseModel["message"] != null &&
          afterAPIResetPasswordResponseModel["message"]!.isNotEmpty && afterAPIResetPasswordResponseModel["message"].startsWith("Password changed successfully")) {

        if (context.mounted) {

          MethodConstants.showCustomToastNotification(
            message: AppConstants.changePasswordSuccess.tr,
            status: 0,
            title: AppConstants.successText.tr,
            toastColor: customColors.successColor!,
            context: context,
          );
        }
        if(context.mounted) {
          logOutResponseModel = await authenticationAPIRepository
              .logoutCallRepo(
            context: context,
          );

          if (logOutResponseModel != null) {
            afterAPILogOutResponseModel.value = logOutResponseModel!;

            log("verifyOtpResponseModelToJson : ${jsonEncode(afterAPILogOutResponseModel)}",);

            if (afterAPILogOutResponseModel["message"] != null ) {

              await SharedPreferenceService.clearPreference();
              // Get.toNamed(RoutesConstants.resetPasswordSuccessScreen);
            }
          }
          Get.toNamed(RoutesConstants.passwordResetSuccessScreen);
          // Get.toNamed(RoutesConstants.resetPasswordSuccessScreen);
        }
      }
      apiCallLoader.value = false;
      updateProfileLoader.value = false;

      update();
    } else {
      apiCallLoader.value = false;
      updateProfileLoader.value = false;

      update();
    }
  }
  //
  // UpdateProfileDataResponseModel? updateProfileResponseModel;
  // Rx<UpdateProfileDataResponseModel> afterAPIUpdateProfileResponseModel =
  //     UpdateProfileDataResponseModel().obs;
  //
  //
  // callUpdateProfileAPI({required BuildContext context,required Map<String, dynamic> updateProfileRequestModel}) async {
  //   updateProfileLoader.value = true;
  //   update();
  //
  //   updateProfileResponseModel = await authenticationAPIRepository
  //       .updateProfileModelRepo(
  //     context: context,
  //     updateProfileRequestModel: updateProfileRequestModel,
  //   );
  //   if (updateProfileResponseModel != null) {
  //
  //     afterAPIUpdateProfileResponseModel.value =
  //     updateProfileResponseModel!;
  //     Get.back();
  //   }updateProfileLoader.value = false;
  //   update();
  // }


}
