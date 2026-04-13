import 'package:get/get.dart';

import '../../../../infrastructure/data_access_layer/networks/service/APIProviders/login_api_provider.dart';
import '../../../../infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'multi_selectable_inner_flow_screens__controller.dart';

class MultiSelectableInnerFLowScreensBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IUserAuthenticationApiProvider>(() => UserAuthenticationAPIProvider());
    Get.lazyPut<IUserAuthenticationAPIRepository>(() => UserAuthenticationAPIRepository(userAuthenticationApiProvider: Get.find()));

    Get.put(MultiSelectableInnerFLowScreensController(authenticationAPIRepository: Get.find()));
  }
}
