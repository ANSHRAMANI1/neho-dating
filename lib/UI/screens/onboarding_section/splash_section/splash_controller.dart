import 'dart:developer';

import 'package:firebase_app_installations/firebase_app_installations.dart' show FirebaseInstallations;
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/storage_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/profile_data_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

class SplashController extends GetxController
    with GetSingleTickerProviderStateMixin {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  SplashController({required this.authenticationAPIRepository});

  RxBool showToast = false.obs;
  RxBool showOnboard = true.obs;

  @override
  void onInit() {
    checkInstallationId();
    SharedPreferenceService.getBoolValue(StorageConstants.showOnboard).then(
        (value){
          showOnboard.value = value ?? true;
          update();
        }
    );
    Future.delayed(Duration(seconds: 2)).then((_) async {
      await GeolocatorPlatform.instance.requestPermission();
      moveToNext();
    });

    super.onInit();
  }

  Future<void> checkInstallationId() async {
    try {
      final fid = await FirebaseInstallations.instance.getId();
      log('🔥 INSTALLATION ID: $fid');
    } catch (e) {
      log('❌ INSTALLATION ID ERROR: $e');
    }
  }
  moveToNext() async {
    bool loggedIn = await SharedPreferenceService.getLoggedIn;
    if (loggedIn) {
      ProfileDataResponseModel? profileDataResponseModel = await authenticationAPIRepository.getProfileDataRepo(context: Get.context!);
      if(profileDataResponseModel != null && profileDataResponseModel.user != null) {
        await SharedPreferenceService.saveUserDetail(userDataModelToJson(profileDataResponseModel.user!));
        String? userDetail = await SharedPreferenceService.getUserDetail;
        if (userDetail != null) {
          log("userDetail : $userDetail");
          UserDataModel userData = userDataModelFromJson(userDetail);
          if (userData.profileCompleted != null && userData.profileCompleted!) {
            Get.offAllNamed(RoutesConstants.homeNavigationScreen);
          } else {
            Get.offAllNamed(
              RoutesConstants.profileSetupMainScreen,
              arguments: true,
            );
          }
        } else {
          Get.offAllNamed(
            RoutesConstants.profileSetupMainScreen,
            arguments: true,
          );
        }
      }
    } else {
      Get.offAllNamed(showOnboard.value ? RoutesConstants.onBoardScreen : RoutesConstants.loginScreen);
    }
  }

  showLocationToast({required BuildContext context}) async {

    LocationPermission permission = await GeolocatorPlatform.instance
        .requestPermission();
    log("permission : ${permission.toString()}");

    if(context.mounted) {
      if (permission == LocationPermission.deniedForever && !(showToast.value)) {
        MethodConstants.showCustomToastNotification(
          context: context,
          message:
          "Please allow Location permission to meet your nearby partners",
          status: 1,
          title: "Allow Location",
          toastColor: Color(0XFFEF4444),
        );
        showToast.value = true;
        update();
      }
    }


  }
}
