import 'package:get/get.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/swipe_user_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

class MatchUserController extends GetxController {

  IUserAuthenticationAPIRepository authenticationAPIRepository;

  MatchUserController({required this.authenticationAPIRepository});

  Rx<UserDataModel> userDataModel = UserDataModel().obs;
  Rx<MatchedUser> matchedUserData = MatchedUser().obs;
  RxBool screenLoader = true.obs;

  @override
  void onInit() {

    if(Get.arguments != null) {
      if(Get.arguments is MatchedUser) {
        matchedUserData.value = Get.arguments;
        loadProfileData();
      }
    }
    super.onInit();
  }

  loadProfileData() async {
    screenLoader.value = true;
    update();

    String? getUserDetailString = await SharedPreferenceService.getUserDetail;

    if(getUserDetailString != null) {
      userDataModel.value = userDataModelFromJson(getUserDetailString);

      screenLoader.value = false;
      update();
    }


  }

}