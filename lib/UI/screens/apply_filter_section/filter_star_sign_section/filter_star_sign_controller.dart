import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

class FilterStarSignController extends GetxController {

  IUserAuthenticationAPIRepository authenticationAPIRepository;

  FilterStarSignController({required this.authenticationAPIRepository});

  RxString selectedStarSignOption = AppConstants.selectText.tr.obs;

  RxList<String> starSignOptionList =[
    AppConstants.ariesText,
    AppConstants.leoText,
    AppConstants.sagittariusText,
    AppConstants.taurusText,
    AppConstants.virgoText,
    AppConstants.capricornText,
    AppConstants.geminiText,
    AppConstants.libraText,
    AppConstants.aquariusText,
    AppConstants.cancerText,
    AppConstants.scorpioText,
    AppConstants.piscesText,
  ].obs;

  RxBool showStarSignError = false.obs;
  RxBool apiLoader = false.obs;



  @override
  void onInit() {

    if(Get.arguments != null) {
      if(Get.arguments is String) {
        selectedStarSignOption.value = Get.arguments;
        update();
      }
    } else {
      selectedStarSignOption.value = AppConstants.selectText.tr;
      update();
    }
    update();
    super.onInit();
  }

}