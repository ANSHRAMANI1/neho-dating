import 'dart:developer';
import 'package:get/get.dart';
import 'package:neho_app/Infrastructure/Commons/Constants/app_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/storage_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/profile_data_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

@pragma('vm:entry-point')
class HomeNavigationController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  HomeNavigationController({required this.authenticationAPIRepository});

  RxBool apiLoader = true.obs;
  RxBool showSuggestion = false.obs;
  RxBool isMaintenance = false.obs;
  RxBool somethingWrong = false.obs;
  RxBool isBlock = false.obs;
  RxInt currentBottomIndex = 2.obs;
  ProfileDataResponseModel? profileDataResponseModel;
  Rx<ProfileDataResponseModel> afterAPIProfileDataResponseModel =
      ProfileDataResponseModel().obs;

  @override
  void onInit() {
    if(Get.arguments!=null){
      currentBottomIndex.value=Get.arguments["index"];
    }
    SharedPreferenceService.getBoolValue(StorageConstants.showHomeHint).then((
        value,
        ) {
      showSuggestion.value = value ?? true;
      update();
    });
    updateProfileData();
    update();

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

        AppConstants.advanceFilterRequestModel.relationshipGoal = afterAPIProfileDataResponseModel.value.user!.relationshipGoal;
        log("afterAPIProfileDataResponseModel.value.user!.relationshipGoal : ${afterAPIProfileDataResponseModel.value.user!.relationshipGoal}");
        log("AppConstants.advanceFilterRequestModel.relationshipGoal : ${AppConstants.advanceFilterRequestModel.relationshipGoal}");
        AppConstants.advanceFilterRequestModel.interests = afterAPIProfileDataResponseModel.value.user!.interests;
        await SharedPreferenceService.saveUserDetail(
          userDataModelToJson(afterAPIProfileDataResponseModel.value.user!),
        );
        isMaintenance.value = afterAPIProfileDataResponseModel.value.appConfiguration?.maintenance ??
            false;
        isBlock.value = afterAPIProfileDataResponseModel.value.user?.blockByAdmin ?? false;
        apiLoader.value = false;
        update();
      }
    } else {
      apiLoader.value = false;
      somethingWrong.value = true;
      update();
    }
  }
}
