import 'package:get/get.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/main_home_swipe_controller.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIProviders/login_api_provider.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

class MainHomeSwipeBinding extends Bindings {
  @override
  void dependencies() {

    Get.lazyPut<IUserAuthenticationApiProvider>(() => UserAuthenticationAPIProvider());
    Get.lazyPut<IUserAuthenticationAPIRepository>(() => UserAuthenticationAPIRepository(userAuthenticationApiProvider: Get.find()));

    Get.put(MainHomeSwipeController(authenticationAPIRepository: Get.find()));
  }
}