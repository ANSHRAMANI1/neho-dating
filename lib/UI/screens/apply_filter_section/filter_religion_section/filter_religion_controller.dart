import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

class FilterReligionController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  FilterReligionController({required this.authenticationAPIRepository});

  RxString selectedReligionOption = AppConstants.selectText.tr.obs;

  RxList<String> religionOptionList =[
    AppConstants.agnostic,
    AppConstants.atheist,
    AppConstants.buddhist,
    AppConstants.catholic,
    AppConstants.christian,
    AppConstants.hindu,
    AppConstants.jain,
    AppConstants.jewish,
  ].obs;

  RxBool showWorkoutError = false.obs;
  RxBool apiLoader = false.obs;



  @override
  void onInit() {

    if(Get.arguments != null) {
      if(Get.arguments is String) {
        selectedReligionOption.value = Get.arguments;
        update();
      }
    } else {
      selectedReligionOption.value = AppConstants.selectText.tr;
      update();
    }
    update();
    super.onInit();
  }
}
