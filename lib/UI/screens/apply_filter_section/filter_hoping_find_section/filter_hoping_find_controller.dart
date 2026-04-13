import 'dart:developer';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/Infrastructure/Commons/Constants/app_constants.dart';

class FilterHopingFindController extends GetxController {

  IUserAuthenticationAPIRepository authenticationAPIRepository;

  FilterHopingFindController({required this.authenticationAPIRepository});

  RxBool apiLoader = false.obs;
  RxList<String> newSelectedHopingFind = <String>[].obs;
  RxList<String> hopingFindModelList = [
    AppConstants.longTermRelationshipText,
    AppConstants.lifePartnerText,
    AppConstants.funCasualDatesText,
    AppConstants.newFriendsText,
    AppConstants.stillFigureOutText,
  ].obs;
  RxBool showHopingFindError = false.obs;
  Rx<UserDataModel> userDataModel = UserDataModel().obs;
  RxBool updateProfile = false.obs;

  @override
  void onInit() {
    getProfileData();
    super.onInit();
  }

  getProfileData() async {

    if(AppConstants.advanceFilterRequestModel.relationshipGoal != null && AppConstants.advanceFilterRequestModel.relationshipGoal!.isNotEmpty) {
      newSelectedHopingFind.value = AppConstants.advanceFilterRequestModel.relationshipGoal!;
      log("newSelectedHopingFind.value : $newSelectedHopingFind");
      update();
    }

    /*String? userDetail = await SharedPreferenceService.getUserDetail;

    if(userDetail != null) {
      userDataModel.value = userDataModelFromJson(userDetail);
      newSelectedHopingFind.value = userDataModel.value.relationshipGoal!;
      update();
    }*/


  }
}