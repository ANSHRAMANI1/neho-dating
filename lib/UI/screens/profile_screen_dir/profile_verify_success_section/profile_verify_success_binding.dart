import 'package:get/get.dart';
import 'package:neho_app/UI/screens/profile_screen_dir/profile_verify_success_section/profile_verify_success_controller.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIProviders/login_api_provider.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

class ProfileVerifySuccessBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IUserAuthenticationApiProvider>(() => UserAuthenticationAPIProvider());
    Get.lazyPut<IUserAuthenticationAPIRepository>(() => UserAuthenticationAPIRepository(userAuthenticationApiProvider: Get.find()));

    Get.put(ProfileVerifySuccessController(authenticationAPIRepository: Get.find()));
  }
}