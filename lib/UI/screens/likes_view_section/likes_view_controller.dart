import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_swiper_src/controller/card_stack_swiper_controller.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/get_you_like_model.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/swipe_user_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

class LikesViewController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  LikesViewController({required this.authenticationAPIRepository});

  RxBool likesMainLoader = true.obs;
  RxBool hasPremium = false.obs;
  RxBool noPremiumNoData = false.obs;
  RxBool noPremiumNoLikesYouData = false.obs;
  RxBool noPremiumNoYouLikesData = false.obs;
  RxBool hasPremiumNoLikesYouData = false.obs;
  RxBool hasPremiumNoYouLikesData = false.obs;
  RxInt currentLikeTab = 0.obs;
  Rx<UserDataModel> userData = UserDataModel().obs;
  GetYouLikeModel? getYouLikeModel;
  Rx<GetYouLikeModel> afterGetYouLikeModel = GetYouLikeModel().obs;
  RxList<LikeUserModel> originalYouLikeUserModelList = <LikeUserModel>[].obs;
  GetYouLikeModel? getLikesYouModel;
  Rx<GetYouLikeModel> afterGetLikesYouModel = GetYouLikeModel().obs;
  RxList<LikeUserModel> likesYouUserModelList = <LikeUserModel>[].obs;
  RxInt likeYouFilterTabIndex = 0.obs;
  RxInt likeSentFilterTabIndex = 0.obs;
  int? currentInteractiveIndex;

  @override
  void onInit() {
    updateData();
    super.onInit();
  }

  updateData() async {
    likesMainLoader.value = true;
    noPremiumNoData.value = false;
    noPremiumNoLikesYouData.value = false;
    noPremiumNoYouLikesData.value = false;
    hasPremiumNoLikesYouData.value = false;
    hasPremiumNoYouLikesData.value = false;
    currentLikeTab = 0.obs;
    originalYouLikeUserModelList = <LikeUserModel>[].obs;
    likesYouUserModelList = <LikeUserModel>[].obs;
    likeYouFilterTabIndex = 0.obs;
    likeSentFilterTabIndex = 0.obs;
    update();

    String? userDetail = await SharedPreferenceService.getUserDetail;

    if (userDetail != null) {
      userData.value = userDataModelFromJson(userDetail);
      hasPremium.value = true;
      //hasPremium.value = userData.value.isPremium!;
      update();
    }

    getYouLikeModel = await authenticationAPIRepository
        .getYouLikeListResponseModelRepo(context: Get.context!, page: "");

    if (getYouLikeModel != null) {
      afterGetYouLikeModel.value = getYouLikeModel!;

      if (afterGetYouLikeModel.value.users != null &&
          afterGetYouLikeModel.value.users!.isNotEmpty) {
        originalYouLikeUserModelList.value = List<LikeUserModel>.generate(
          afterGetYouLikeModel.value.users!.length,
          (index) {
            LikeUserModel likeUserModel =
                afterGetYouLikeModel.value.users![index];
            return LikeUserModel(
              originalIndex: index,
              age: likeUserModel.age,
              userId: likeUserModel.userId,
              username: likeUserModel.username,
              name: likeUserModel.name,
              gender: likeUserModel.gender,
              profilePicture: likeUserModel.profilePicture,
              isCosmicBoosted: likeUserModel.isCosmicBoosted,
              isPhotoVerified: likeUserModel.isPhotoVerified,
              isPremium: likeUserModel.isPremium,
              distanceKm: likeUserModel.distanceKm,
              howManyLikeGotMatchedUser:
                  likeUserModel.howManyLikeGotMatchedUser,
            );
          },
        );
        update();
        if (afterGetYouLikeModel.value.hasMore != null &&
            afterGetYouLikeModel.value.hasMore!) {
          Future.delayed(Duration(seconds: 5)).then((value) {
            addAllLikeByMeData(
                context: Get.context!,
                nextCursorName: afterGetYouLikeModel.value.nextCursor!,
                length: 10
            );
          });

        }
      }
    }

    getLikesYouModel = await authenticationAPIRepository
        .getLikesYouListResponseModelRepo(context: Get.context!, page: "");

    if (getLikesYouModel != null) {
      afterGetLikesYouModel.value = getLikesYouModel!;

      if (afterGetLikesYouModel.value.users != null &&
          afterGetLikesYouModel.value.users!.isNotEmpty) {
        likesYouUserModelList.value = List<LikeUserModel>.generate(
          afterGetLikesYouModel.value.users!.length,
          (index) {
            LikeUserModel likeUserModel =
                afterGetLikesYouModel.value.users![index];
            return LikeUserModel(
              originalIndex: index,
              age: likeUserModel.age,
              userId: likeUserModel.userId,
              username: likeUserModel.username,
              name: likeUserModel.name,
              gender: likeUserModel.gender,
              profilePicture: likeUserModel.profilePicture,
              isCosmicBoosted: likeUserModel.isCosmicBoosted,
              isPhotoVerified: likeUserModel.isPhotoVerified,
              isPremium: likeUserModel.isPremium,
              distanceKm: likeUserModel.distanceKm,
              howManyLikeGotMatchedUser:
                  likeUserModel.howManyLikeGotMatchedUser,
              cardStackSwiperController: CardStackSwiperController(),
              swipeLeft: false,
              swipeRight: false,
            );
          },
        );
        update();

        if (afterGetLikesYouModel.value.hasMore != null &&
            afterGetLikesYouModel.value.hasMore!) {

          Future.delayed(Duration(seconds: 5)).then((value) {
            addAllLikeByYouData(
                context: Get.context!,
                nextCursorName: afterGetLikesYouModel.value.nextCursor!,
                length: 10
            );
          });


        }
      }
    }

    if (!(hasPremium.value) &&
        originalYouLikeUserModelList.isEmpty &&
        likesYouUserModelList.isEmpty) {
      likesMainLoader.value = false;
      noPremiumNoData.value = true;
      update();
    }
    if (!(hasPremium.value) && originalYouLikeUserModelList.isEmpty) {
      likesMainLoader.value = false;
      noPremiumNoYouLikesData.value = true;
      update();
    }
    if (!(hasPremium.value) && likesYouUserModelList.isEmpty) {
      likesMainLoader.value = false;
      noPremiumNoLikesYouData.value = true;
      update();
    }
    if (hasPremium.value && originalYouLikeUserModelList.isEmpty) {
      likesMainLoader.value = false;
      hasPremiumNoYouLikesData.value = true;
      update();
    }
    if (hasPremium.value && likesYouUserModelList.isEmpty) {
      likesMainLoader.value = false;
      hasPremiumNoLikesYouData.value = true;
      update();
    }

    if (likesYouUserModelList.isNotEmpty &&
        originalYouLikeUserModelList.isNotEmpty) {
      likesMainLoader.value = false;
      update();
    }
  }

  addAllLikeByMeData({
    required BuildContext context,
    required String nextCursorName,
    required int length,
  }) async {
    GetYouLikeModel? getYouLikeModel = await authenticationAPIRepository
        .getYouLikeListResponseModelRepo(context: context, page: nextCursorName);

    if (getYouLikeModel != null) {
      if (getYouLikeModel.users != null) {
        originalYouLikeUserModelList.addAll(
          List<LikeUserModel>.generate(getYouLikeModel.users!.length, (
            currentIndex,
          ) {
            LikeUserModel likeUserModel = getYouLikeModel.users![currentIndex];
            return LikeUserModel(
              originalIndex: length + currentIndex,
              age: likeUserModel.age,
              userId: likeUserModel.userId,
              username: likeUserModel.username,
              name: likeUserModel.name,
              gender: likeUserModel.gender,
              profilePicture: likeUserModel.profilePicture,
              isCosmicBoosted: likeUserModel.isCosmicBoosted,
              isPhotoVerified: likeUserModel.isPhotoVerified,
              isPremium: likeUserModel.isPremium,
              distanceKm: likeUserModel.distanceKm,
              howManyLikeGotMatchedUser:
                  likeUserModel.howManyLikeGotMatchedUser,
            );
          }),
        );
        update();

        if((getYouLikeModel.hasMore != null && getYouLikeModel.hasMore!) && (getYouLikeModel.nextCursor != null && getYouLikeModel.nextCursor!.isNotEmpty)){
          if(context.mounted) {
            Future.delayed(Duration(seconds: 5)).then((value) {
              if(context.mounted) {
                addAllLikeByMeData(
                    context: context,
                    nextCursorName: getYouLikeModel.nextCursor!,
                    length: length + 10
                );
              }
            });
          }
        }
      }
    }
  }

  addAllLikeByYouData({
    required BuildContext context,
    required String nextCursorName,
    required int length,
  }) async {
      GetYouLikeModel? getYouLikeModel = await authenticationAPIRepository
          .getLikesYouListResponseModelRepo(context: context, page: nextCursorName);

      if (getYouLikeModel != null) {
        if (getYouLikeModel.users != null) {
          likesYouUserModelList.addAll(
            List<LikeUserModel>.generate(getYouLikeModel.users!.length, (
              currentIndex,
            ) {
              LikeUserModel likeUserModel =
                  getYouLikeModel.users![currentIndex];
              return LikeUserModel(
                originalIndex: length + currentIndex,
                age: likeUserModel.age,
                userId: likeUserModel.userId,
                username: likeUserModel.username,
                name: likeUserModel.name,
                gender: likeUserModel.gender,
                profilePicture: likeUserModel.profilePicture,
                isCosmicBoosted: likeUserModel.isCosmicBoosted,
                isPhotoVerified: likeUserModel.isPhotoVerified,
                isPremium: likeUserModel.isPremium,
                distanceKm: likeUserModel.distanceKm,
                howManyLikeGotMatchedUser:
                    likeUserModel.howManyLikeGotMatchedUser,
              );
            }),
          );
          update();

          if((getYouLikeModel.hasMore != null && getYouLikeModel.hasMore!) && (getYouLikeModel.nextCursor != null && getYouLikeModel.nextCursor!.isNotEmpty)){
            if(context.mounted) {
              Future.delayed(Duration(seconds: 5)).then((value) {
                if(context.mounted) {
                  addAllLikeByYouData(
                      context: context,
                      nextCursorName: getYouLikeModel.nextCursor!,
                      length: length + 10
                  );
                }
              });
            }
          }
        }
      }
  }

  Future<SwipeUserResponseModel?> callAPICallingOnSwipe({
    required BuildContext context,
    required String direction,
    required String userId,
  }) async {
    Map<String, dynamic> swipeUserResponseModel = {
      "matched_profile_user_id": userId,
      "swipe_type": direction,
    };

    log("swipeUserResponseModel : ${jsonEncode(swipeUserResponseModel)}");
    return authenticationAPIRepository.postSwipeDataRepo(
      context: Get.context!,
      postSwipeRequestModel: swipeUserResponseModel,
    );
  }
}
