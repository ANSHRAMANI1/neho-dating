import 'package:get/get.dart';
import 'package:neho_app/UI/screens/profile_inner_flow_screens_dir/writable_screens/writable_inner_flow_screens_controller.dart';

import '../../../../infrastructure/data_access_layer/networks/service/APIProviders/login_api_provider.dart';
import '../../../../infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

class WritableInnerFLowScreensBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IUserAuthenticationApiProvider>(() => UserAuthenticationAPIProvider());
    Get.lazyPut<IUserAuthenticationAPIRepository>(() => UserAuthenticationAPIRepository(userAuthenticationApiProvider: Get.find()));

    Get.put(WritableInnerFLowScreensController(authenticationAPIRepository: Get.find()));
  }
}
