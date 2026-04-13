import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/requests/advance_filter_request_model.dart';
import 'package:neho_app/infrastructure/models/requests/basic_filter_request_model.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

class ApplyFilterController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  ApplyFilterController({required this.authenticationAPIRepository});

  RxBool apiLoader = false.obs;
  RxBool noData = false.obs;

  RxInt currentFilterTab = 0.obs;
  Rx<UserDataModel> userDataModel = UserDataModel().obs;
  RxList<String> preferredMeetingGender = <String>[].obs;
  RxDouble sliderValue = 12.0.obs;
  Rx<RangeValues> rangeValues = RangeValues(24, 52).obs;
  Rx<RangeValues> heightRangeValues = RangeValues(150, 168).obs;

  RxBool updateFilterLoading = false.obs;
  RxList<String> relationShipGoal = <String>[].obs;
  RxList<String> interests = <String>[].obs;
  Rx<String> selectedWorkout = "".obs;
  Rx<String> selectedDrinking = "".obs;
  Rx<String> selectedSmoking = "".obs;
  Rx<String> selectedStarSign = "".obs;


  @override
  void onInit() {
    getProfileData();
    super.onInit();
  }

  getProfileData() async {

    log("advanceFilterRequestModel : ${advanceFilterRequestModelToJson(AppConstants.advanceFilterRequestModel)}");
    log("basicFilterRequestModel : ${basicFilterRequestModelToJson(AppConstants.basicFilterRequestModel)}");

    String? userDetail = await SharedPreferenceService.getUserDetail;

    if(userDetail != null) {
      userDataModel.value = userDataModelFromJson(userDetail);
      preferredMeetingGender.value = userDataModel.value.preferredMeetingGender!;
      sliderValue.value = userDataModel.value.preferredDistanceKm!.toDouble();
      update();
    }

    if(AppConstants.basicFilterRequestModel.distance != null) {
      sliderValue.value = AppConstants.basicFilterRequestModel.distance!.toDouble();
    }

    if(AppConstants.basicFilterRequestModel.minAge != null && AppConstants.basicFilterRequestModel.maxAge != null) {
      rangeValues.value = RangeValues(AppConstants.basicFilterRequestModel.minAge!.toDouble(), AppConstants.basicFilterRequestModel.maxAge!.toDouble());
    }

    if(AppConstants.advanceFilterRequestModel.relationshipGoal != null && AppConstants.advanceFilterRequestModel.relationshipGoal!.isNotEmpty) {
      relationShipGoal.value = AppConstants.advanceFilterRequestModel.relationshipGoal!;
    } else {
      relationShipGoal.value = userDataModel.value.relationshipGoal!;
    }

    if(AppConstants.advanceFilterRequestModel.interests != null && AppConstants.advanceFilterRequestModel.interests!.isNotEmpty) {
      interests.value = AppConstants.advanceFilterRequestModel.interests!;
    } else {
      interests.value = userDataModel.value.interests!;
    }

    if(AppConstants.advanceFilterRequestModel.minHeight != null && AppConstants.advanceFilterRequestModel.maxHeight != null) {
      heightRangeValues.value = RangeValues(AppConstants.advanceFilterRequestModel.minHeight!.toDouble(), AppConstants.advanceFilterRequestModel.maxHeight!.toDouble());
    }

    if(AppConstants.advanceFilterRequestModel.workout != null && AppConstants.advanceFilterRequestModel.workout!.isNotEmpty) {
      selectedWorkout.value = AppConstants.advanceFilterRequestModel.workout!;
    }

    if(AppConstants.advanceFilterRequestModel.drinking != null && AppConstants.advanceFilterRequestModel.drinking!.isNotEmpty) {
      selectedDrinking.value = AppConstants.advanceFilterRequestModel.drinking!;
    }

    if(AppConstants.advanceFilterRequestModel.smoking != null && AppConstants.advanceFilterRequestModel.smoking!.isNotEmpty) {
      selectedSmoking.value = AppConstants.advanceFilterRequestModel.smoking!;
    }

    if(AppConstants.advanceFilterRequestModel.starSign != null && AppConstants.advanceFilterRequestModel.starSign!.isNotEmpty) {
      selectedStarSign.value = AppConstants.advanceFilterRequestModel.starSign!;
    }

    update();

  }
}
