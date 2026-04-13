import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

class FilterWorkoutController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  FilterWorkoutController({required this.authenticationAPIRepository});

  RxString selectedWorkoutOption = AppConstants.selectText.tr.obs;

  RxList<String> workoutOptionList = [
    AppConstants.everydayText,
    AppConstants.oftenText,
    AppConstants.sometimesText,
    AppConstants.neverText,
  ].obs;

  RxBool showWorkoutError = false.obs;
  RxBool apiLoader = false.obs;



  @override
  void onInit() {

    if(Get.arguments != null) {
      if(Get.arguments is String) {
        selectedWorkoutOption.value = Get.arguments;
        update();
      }
    } else {
      selectedWorkoutOption.value = AppConstants.selectText.tr;
      update();
    }
    update();
    super.onInit();
  }
}
