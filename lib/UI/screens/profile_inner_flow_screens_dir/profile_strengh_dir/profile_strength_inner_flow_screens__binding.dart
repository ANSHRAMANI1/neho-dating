import 'package:get/get.dart';
import 'package:neho_app/UI/screens/profile_inner_flow_screens_dir/profile_strengh_dir/profile_strength_inner_flow_screens__controller.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIProviders/login_api_provider.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

class ProfileStrengthInnerFLowScreensBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IUserAuthenticationApiProvider>(() => UserAuthenticationAPIProvider());
    Get.lazyPut<IUserAuthenticationAPIRepository>(() => UserAuthenticationAPIRepository(userAuthenticationApiProvider: Get.find()));

    Get.put(ProfileStrengthInnerFLowScreensController(authenticationAPIRepository: Get.find()));
  }
}
