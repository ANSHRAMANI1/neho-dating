import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/daily_cosmic_tip_model.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/matched_user_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

class DailyCosmicTipController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  DailyCosmicTipController({required this.authenticationAPIRepository});

  DailyCosmicTipModel? dailyCosmicTipModel;
  Rx<DailyCosmicTipModel> afterAPIDailyCosmicTipModel =
      DailyCosmicTipModel().obs;

  RxBool apiLoader = true.obs;
  RxBool noData = false.obs;
  RxBool noMatchData = false.obs;
  Rx<MatchedUserModel>? matchedUserModelList;
  RxList<MatchedUserModel> recommendationUserModelList = <MatchedUserModel>[].obs;
  Rx<CosmicTip> cosmicTipModel = CosmicTip().obs;

  UserDataModel? storedUserDataModel;



  @override
  void onInit() {
    getDailyCosmicTip();
    update();
    super.onInit();
  }

  getDailyCosmicTip() async {
    apiLoader.value = true;
    update();

    String? userDetail = await SharedPreferenceService.getUserDetail;

    if(userDetail != null && userDetail.isNotEmpty) {
      storedUserDataModel = userDataModelFromJson(userDetail);
    }

    dailyCosmicTipModel = await authenticationAPIRepository
        .getDailyCosmicTipRepo(context: Get.context!);

    if (dailyCosmicTipModel != null) {
      afterAPIDailyCosmicTipModel.value = dailyCosmicTipModel!;

      if ((afterAPIDailyCosmicTipModel.value.cosmicTip != null &&
              afterAPIDailyCosmicTipModel.value.cosmicTip!.insight != null) &&
          (afterAPIDailyCosmicTipModel.value.topMatches != null &&
              afterAPIDailyCosmicTipModel.value.topMatches!.isNotEmpty)) {


      } else {
        apiLoader.value = false;
      }

      if (afterAPIDailyCosmicTipModel.value.cosmicTip != null) {
        cosmicTipModel.value = afterAPIDailyCosmicTipModel.value.cosmicTip!;
        if (cosmicTipModel.value.insight != null &&
            cosmicTipModel.value.insight!.isNotEmpty) {
        } else {}
      }
      if(afterAPIDailyCosmicTipModel.value.recommendations != null &&
          afterAPIDailyCosmicTipModel.value.recommendations!.isNotEmpty){
        recommendationUserModelList.value = afterAPIDailyCosmicTipModel.value.recommendations ?? [];
        log("recommendationUserModelList.value data ====> $recommendationUserModelList");
        update();
      }
      if (afterAPIDailyCosmicTipModel.value.bestTodayMatch != null) {
        log("afterAPIDailyCosmicTipModel.value.bestTodayMatch data ====> ${afterAPIDailyCosmicTipModel.value.bestTodayMatch}");

        matchedUserModelList = afterAPIDailyCosmicTipModel.value.bestTodayMatch!.obs;
        update();

        log("controller.matchedUserModelList ===> ${jsonEncode(matchedUserModelList?.value)}");
        update();
      } else {
        noMatchData.value = true;
        update();
      }
      apiLoader.value = false;
      update();
    }
  }
}
