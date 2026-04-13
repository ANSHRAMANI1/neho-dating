import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

class FilterDrinkingController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  FilterDrinkingController({required this.authenticationAPIRepository});

  RxString selectedDrinkingOption = AppConstants.selectText.tr.obs;

  RxList<String> drinkingOptionList =[
    AppConstants.yesDrinkText,
    AppConstants.drinkSometimesText,
    AppConstants.rarelyDrinkText,
    AppConstants.noDrinkText,
  ].obs;

  RxBool showWorkoutError = false.obs;
  RxBool apiLoader = false.obs;



  @override
  void onInit() {

    if(Get.arguments != null) {
      if(Get.arguments is String) {
        selectedDrinkingOption.value = Get.arguments;
        update();
      }
    } else {
      selectedDrinkingOption.value = AppConstants.selectText.tr;
      update();
    }
    update();
    super.onInit();
  }
}
