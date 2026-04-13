import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/profile_data_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

class AccountCreateSuccessController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  AccountCreateSuccessController({required this.authenticationAPIRepository});

  ProfileDataResponseModel? profileDataResponseModel;
  Rx<ProfileDataResponseModel> afterAPIGetProfileDataResponseModel =
      ProfileDataResponseModel().obs;

  @override
  void onInit() {
    update();
    super.onInit();
  }

  getAndSaveProfileData(BuildContext context) async {
    await Future.delayed(Duration(seconds: 2));

    if (context.mounted) {
      profileDataResponseModel = await authenticationAPIRepository
          .getProfileDataRepo(context: context);

      if (profileDataResponseModel != null) {
        afterAPIGetProfileDataResponseModel.value = profileDataResponseModel!;

        if (afterAPIGetProfileDataResponseModel.value.user != null) {
          await SharedPreferenceService.saveUserDetail(
            userDataModelToJson(
              afterAPIGetProfileDataResponseModel.value.user!,
            ),
          );

          Get.offAllNamed(RoutesConstants.homeNavigationScreen);
        }
      }
    }
  }
}
