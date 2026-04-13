import 'package:get/get.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

class ProfileVerifyRejectController extends GetxController {

  IUserAuthenticationAPIRepository authenticationAPIRepository;
  ProfileVerifyRejectController({required this.authenticationAPIRepository});

  @override
  void onInit() {

    update();
    super.onInit();
  }

}