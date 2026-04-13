import 'package:get/get.dart';


import 'package:neho_app/UI/screens/setting_screen_dir/setting_screen_controller.dart';

import '../../../infrastructure/data_access_layer/networks/service/APIProviders/login_api_provider.dart';
import '../../../infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

class SettingScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IUserAuthenticationApiProvider>(() => UserAuthenticationAPIProvider());
    Get.lazyPut<IUserAuthenticationAPIRepository>(() => UserAuthenticationAPIRepository(userAuthenticationApiProvider: Get.find()));

    Get.put(SettingScreenController(authenticationAPIRepository: Get.find()));
  }
}