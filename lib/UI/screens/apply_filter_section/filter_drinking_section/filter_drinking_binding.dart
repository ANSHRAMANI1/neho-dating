import 'package:get/get.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_drinking_section/filter_drinking_controller.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIProviders/login_api_provider.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

class FilterDrinkingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IUserAuthenticationApiProvider>(
      () => UserAuthenticationAPIProvider(),
    );
    Get.lazyPut<IUserAuthenticationAPIRepository>(
      () => UserAuthenticationAPIRepository(
        userAuthenticationApiProvider: Get.find(),
      ),
    );

    Get.lazyPut<FilterDrinkingController>(
      () => FilterDrinkingController(authenticationAPIRepository: Get.find()),
    );
  }
}
