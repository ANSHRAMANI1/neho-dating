import 'dart:developer';

import 'package:get/get.dart';
import 'package:neho_app/Infrastructure/Commons/Constants/app_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

class FilterPreferredMeetingGenderController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  FilterPreferredMeetingGenderController({required this.authenticationAPIRepository});

  RxBool apiLoader = false.obs;
  RxList<String> newSelectedGenders = <String>[].obs;
  RxList<String> genderList = [AppConstants.maleText, AppConstants.femaleText, AppConstants.nonBinaryText].obs;
  RxBool showLikeToMeetError = false.obs;
  Rx<UserDataModel> userDataModel = UserDataModel().obs;
  RxBool updateProfile = false.obs;

  @override
  void onInit() {
    log("call Init");
    getProfileData();
    super.onInit();
  }

  getProfileData() async {

    String? userDetail = await SharedPreferenceService.getUserDetail;

    if(userDetail != null) {
      userDataModel.value = userDataModelFromJson(userDetail);
      newSelectedGenders.value = userDataModel.value.preferredMeetingGender!;
      update();
    }

  }
}
