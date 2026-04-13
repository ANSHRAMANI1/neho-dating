import 'package:get/get.dart';
import 'package:neho_app/UI/screens/setting_profile_flow_screens_dir/change_password_screens_dir/password_reset_success_section/password_reset_success_controller.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIProviders/login_api_provider.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

class PasswordResetSuccessBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IUserAuthenticationApiProvider>(() => UserAuthenticationAPIProvider());
    Get.lazyPut<IUserAuthenticationAPIRepository>(() => UserAuthenticationAPIRepository(userAuthenticationApiProvider: Get.find()));

    Get.put(PasswordResetSuccessController(authenticationAPIRepository: Get.find()));
  }
}