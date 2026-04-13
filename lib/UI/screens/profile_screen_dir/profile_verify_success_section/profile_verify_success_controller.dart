import 'package:get/get.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

class ProfileVerifySuccessController extends GetxController {

  IUserAuthenticationAPIRepository authenticationAPIRepository;
  ProfileVerifySuccessController({required this.authenticationAPIRepository});

  @override
  void onInit() {
    update();
    super.onInit();
  }

}