import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/get_compare_match_list_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

class ComparingHistoryController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  ComparingHistoryController({
    required this.authenticationAPIRepository,
  });

  UserDataModel storedUserDataModel = UserDataModel();


  GetCompareMatchListResponseModel? getCompareMatchListResponseModel;
  Rx<GetCompareMatchListResponseModel> afterAPIGetCompareMatchListResponseModel =
      GetCompareMatchListResponseModel().obs;
  RxBool getCompareMatchListLoader = false.obs;



  @override
  void onInit() {
    getSearchResultResponse(context: Get.context!);
    loadProfileData();
    super.onInit();
  }

  loadProfileData()async{
    String? getUserDetailString = await SharedPreferenceService.getUserDetail;
    if (getUserDetailString != null) {
      storedUserDataModel = userDataModelFromJson(getUserDetailString);
      update();
      log("User data model detail ===>${jsonEncode(storedUserDataModel)}");
    }
  }
  getSearchResultResponse({required BuildContext context}) async {

      getCompareMatchListLoader.value = true;
      update();


    getCompareMatchListResponseModel = await authenticationAPIRepository
        .getCompareMatchListRepo(
          context: context,
        );

    if (getCompareMatchListResponseModel != null) {
      afterAPIGetCompareMatchListResponseModel.value = getCompareMatchListResponseModel!;


        getCompareMatchListLoader.value = false;
        update();



    } else {
      getCompareMatchListLoader.value = false;

      update();
    }
  }
}
