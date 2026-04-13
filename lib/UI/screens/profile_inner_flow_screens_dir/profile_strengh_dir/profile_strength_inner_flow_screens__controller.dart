
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/profile_data_response_model.dart';


class ProfileStrengthInnerFLowScreensController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  ProfileStrengthInnerFLowScreensController({required this.authenticationAPIRepository});

  RxBool dataLoader = true.obs;




  @override
  Future<void> onInit() async {
    if(Get.arguments!=null){
      dataLoader.value=true;
      update();

      if(Get.arguments != null && Get.arguments is UserDataModel) {
        userProfileModel.value = Get.arguments;
        dataLoader.value=false;
        await getProfileDataAPI(context: Get.context!);
        update();
      }


    }
    super.onInit();
  }
  Future<void> navigateAndRefresh({
    required String route,
    required ProfileStrengthInnerFLowScreensController controller,
    required BuildContext context,
  }) async {
    final result = await Get.toNamed(route);

    if (result != null && result.toString().isNotEmpty && context.mounted) {
      await controller.getProfileDataAPI(context: context);
    }
  }
  ProfileDataResponseModel? getProfileDataResponseModel;
  Rx<ProfileDataResponseModel> afterAPIGetProfileDataResponseModel =
      ProfileDataResponseModel().obs;
  Rx<UserDataModel> userProfileModel = UserDataModel().obs;

  getProfileDataAPI({required BuildContext context}) async {
    dataLoader.value = true;
    update();

    getProfileDataResponseModel = await authenticationAPIRepository
        .getProfileDataRepo(context: context);
    if (getProfileDataResponseModel != null) {
      afterAPIGetProfileDataResponseModel.value = getProfileDataResponseModel!;

      if (afterAPIGetProfileDataResponseModel.value.user != null) {
        userProfileModel.value =
        afterAPIGetProfileDataResponseModel.value.user!;
        update();
      }

      dataLoader.value = false;


      update();
      // if (afterAPIGetProfileDataResponseModel.value.profileCompleted != null &&
      //     afterAPIGetProfileDataResponseModel.value.profileCompleted!) {
      //   profileLoader.value = false;
      //   update();
      // }
    }
  }

}
