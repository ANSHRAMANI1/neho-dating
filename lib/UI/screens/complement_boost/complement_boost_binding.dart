import 'package:get/get.dart';
import 'package:neho_app/UI/screens/complement_boost/complement_boost_controller.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIProviders/login_api_provider.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIProviders/rewards_api_provider.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/rewards_api_repository.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';


class ComplementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IUserAuthenticationApiProvider>(() => UserAuthenticationAPIProvider());
    Get.lazyPut<IUserAuthenticationAPIRepository>(() => UserAuthenticationAPIRepository(userAuthenticationApiProvider: Get.find()));

    Get.lazyPut<IRewardsApiProvider>(() => RewardsApiProvider());
    Get.lazyPut<IRewardsAPIRepository>(() => RewardsAPIRepository(
      rewardsApiProvider: Get.find(),
      userAuthenticationAPIRepository: Get.find(),
    ));

    Get.put(ComplementBoostController(rewardsAPIRepository: Get.find()));
  }
}