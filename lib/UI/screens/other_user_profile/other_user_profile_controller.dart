import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_swiper_src/controller/card_stack_swiper_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/matched_user_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/profile_data_response_model.dart';

class OtherUserProfileController extends GetxController
    with GetSingleTickerProviderStateMixin {

  IUserAuthenticationAPIRepository authenticationAPIRepository;

  OtherUserProfileController({required this.authenticationAPIRepository});

  Rx<MatchedUserModel?>? matchedCosmicUserModel;
  Rx<MatchedUsersResponseModel> afterApiCallMatchedCosmicUsersResponseModel =
      MatchedUsersResponseModel().obs;

  RxBool showCosmicWidget = true.obs;
  RxBool showBottom = true.obs;
  Rx<ScrollController> scrollCosmicController = ScrollController().obs;
  final Rx<CardStackSwiperController> cardCosmicStackSwiperController =
      CardStackSwiperController().obs;
  RxInt currentCosmicIndex = 0.obs;
  RxString profileUserId = ''.obs;
  RxBool isLoad = false.obs;
  RxString feedStatus = "".obs;
  Rx<UserDataModel> userDataModel = UserDataModel().obs;

  ProfileDataResponseModel? getProfileDataResponseModel;
  Rx<ProfileDataResponseModel> afterAPIGetProfileDataResponseModel =
      ProfileDataResponseModel().obs;
  Rx<UserDataModel> userProfileModel = UserDataModel().obs;


  @override
  Future<void> onInit() async {
    // TODO: implement onInit
    scrollCosmicController.value.addListener(() {
      if (scrollCosmicController.value.position.pixels >
          MediaQuery.of(Get.context!).size.width &&
          !(showCosmicWidget.value)) {
        showCosmicWidget.value = true;
        update();
      } else if (scrollCosmicController.value.position.pixels <=
          MediaQuery.of(Get.context!).size.width &&
          showCosmicWidget.value) {
        showCosmicWidget.value = false;
        update();
      }
    });
    if(Get.arguments != null) {
      if( Get.arguments["isLikeSent"] != null){
        showBottom.value = !Get.arguments["isLikeSent"];
      }
      if(Get.arguments["profileUserId"] != null){
        isLoad.value = true;
        update();
        profileUserId.value = Get.arguments["profileUserId"];
        log("User profile id ===> ${profileUserId.value}");
        loadProfileData(profileUserId.value);
      }
    }
    getProfileDataAPI(context: Get.context!);
    super.onInit();
  }


  onLike({required String userId, required String swipeType,required BuildContext context}){
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    authenticationAPIRepository
        .postSwipeDataRepo(
      context: Get.context!,
      postSwipeRequestModel: {
        "matched_profile_user_id": userId,
        "swipe_type": swipeType,
      },
    ).then((swipeUserResponseModel) {
      feedStatus.value = "you_like";
      update();
      if (swipeUserResponseModel != null) {
        if ((swipeUserResponseModel.isMutualMatch != null &&
            swipeUserResponseModel.isMutualMatch!) &&
            (swipeUserResponseModel.matchedUser != null)) {
          Get.toNamed(
            RoutesConstants.matchUserScreen,
            arguments: swipeUserResponseModel.matchedUser,
          );
        }
      }

      if(context.mounted) {
        MethodConstants.showCustomToastNotification(
          message: swipeType == 'right' || swipeType == 'cosmic_boost' ? "Yeah! you liked ${matchedCosmicUserModel?.value?.username}'s profile": "you disliked ${matchedCosmicUserModel?.value?.username}'s profile",
          status: swipeType == 'right' || swipeType == 'cosmic_boost'  ? 0 : 1,
          title: swipeType == 'right'  || swipeType == 'cosmic_boost' ? 'Liked!' : "Disliked!",
          toastColor: swipeType == 'right' || swipeType == 'cosmic_boost'  ? customColors.successColor! : customColors.errorColor!,
          context: context,
        );
      }

    });
  }

  loadProfileData(String matchedUserId) async {
    MatchedUserModel? matchedUserModel =
    await authenticationAPIRepository.getMatchedUserData(
      context: Get.context!,
      matchedUserId:matchedUserId,
    );
    matchedCosmicUserModel = matchedUserModel.obs;
    feedStatus.value = matchedUserModel?.feedStatus ?? "";
    isLoad.value = false;
    update();
  }

  getProfileDataAPI({required BuildContext context}) async {
    isLoad.value = true;
    update();

    getProfileDataResponseModel = await authenticationAPIRepository
        .getProfileDataRepo(
      context: context,
    );
    if (getProfileDataResponseModel != null) {
      afterAPIGetProfileDataResponseModel.value =
      getProfileDataResponseModel!;

      if(afterAPIGetProfileDataResponseModel.value.user != null) {
        userProfileModel.value = afterAPIGetProfileDataResponseModel.value.user!;
        log("User profile cosmic data value ==> ${userProfileModel.value.complimentCount}");
        log("User profile cosmic data value ==> ${userProfileModel.value.boostCount}");
        isLoad.value = false;
        update();
      }
    }
  }

}
