import 'package:get/get.dart';

import '../../../infrastructure/data_access_layer/networks/service/APIProviders/login_api_provider.dart';
import '../../../infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'notification_setting_screen_controller.dart';

class NotificationSettingScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IUserAuthenticationApiProvider>(() => UserAuthenticationAPIProvider());
    Get.lazyPut<IUserAuthenticationAPIRepository>(() => UserAuthenticationAPIRepository(userAuthenticationApiProvider: Get.find()));

    Get.put(NotificationSettingScreenController(authenticationAPIRepository: Get.find()));
  }
}