import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

class FilterSmokingController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  FilterSmokingController({required this.authenticationAPIRepository});

  RxString selectedSmokingOption = AppConstants.selectText.tr.obs;

  RxList<String> smokingOptionList =[
    AppConstants.smokeSometimeText,
    AppConstants.noSmokeText,
    AppConstants.yesSmokeText,
    AppConstants.tryingQuitText,
  ].obs;

  RxBool showWorkoutError = false.obs;
  RxBool apiLoader = false.obs;



  @override
  void onInit() {

    if(Get.arguments != null) {
      if(Get.arguments is String) {
        selectedSmokingOption.value = Get.arguments;
        update();
      }
    } else {
      selectedSmokingOption.value = AppConstants.selectText.tr;
      update();
    }
    update();
    super.onInit();
  }
}
