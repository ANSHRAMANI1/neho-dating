import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/matched_user_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/profile_data_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

class ComplimentController extends GetxController {

  IUserAuthenticationAPIRepository authenticationAPIRepository;
  ComplimentController({required this.authenticationAPIRepository});

  ProfileDataResponseModel? profileDataResponseModel;
  Rx<ProfileDataResponseModel> afterAPIProfileDataResponseModel =
      ProfileDataResponseModel().obs;
  Rx<UserDataModel> userDataModel = UserDataModel().obs;
  RxBool apiLoader = true.obs;
  Rx<MatchedUserModel> matchedUserModelArg = MatchedUserModel().obs;
  RxList<String> imageList = <String>[].obs;


  Rx<TextEditingController> complimentController = TextEditingController().obs;
  Rx<FocusNode> complimentFocusNode = FocusNode().obs;

  final GlobalKey<FormState> complimentFormKey = GlobalKey<FormState>();
  Rx<AutovalidateMode> complimentFormAutoValidateMode =
      AutovalidateMode.disabled.obs;


  @override
  void onInit() {

    if(Get.arguments != null) {
      log("User argument detail ===> ${Get.arguments is MatchedUserModel}");
      log("User argument detail ===> ${jsonEncode(Get.arguments)}");
      
      if(Get.arguments is MatchedUserModel) {
        matchedUserModelArg.value = Get.arguments as MatchedUserModel;
        if(matchedUserModelArg.value.photosUrl != null && matchedUserModelArg.value.photosUrl!.isNotEmpty) {
          imageList.value = matchedUserModelArg.value.photosUrl!.where((element) => element.isNotEmpty).toList();
          update();
        }
      }
    }

    updateProfileData();
    super.onInit();
  }

  updateProfileData() async {
    apiLoader.value = true;
    update();
    profileDataResponseModel = await authenticationAPIRepository
        .getProfileDataRepo(context: Get.context!);
    if (profileDataResponseModel != null) {
      afterAPIProfileDataResponseModel.value = profileDataResponseModel!;

      if (afterAPIProfileDataResponseModel.value.user != null) {
        userDataModel.value = afterAPIProfileDataResponseModel.value.user!;
        await SharedPreferenceService.saveUserDetail(
          userDataModelToJson(afterAPIProfileDataResponseModel.value.user!),
        );
        apiLoader.value = false;
        update();
      }
    } else {
      apiLoader.value = false;
      update();
    }
  }

  sendCompliment({required BuildContext context, required MatchedUserModel matchedUserModel, required String text}) {
    log("Match user model id user id ===> ${matchedUserModel.userId}");
    authenticationAPIRepository
        .postSwipeDataRepo(
      context: context,
      postSwipeRequestModel: {
        "matched_profile_user_id": matchedUserModel.userId,
        "comment": text,
      },
    )
        .then((swipeUserResponseModel) {
      if (swipeUserResponseModel != null) {
        Get.back(result: "comment_added");
      }
    });
  }

}