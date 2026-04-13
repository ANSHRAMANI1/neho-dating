import 'package:get/get.dart';
import 'package:neho_app/UI/screens/cosmic_boost/cosmic_boost_controller.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIProviders/login_api_provider.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIProviders/rewards_api_provider.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/rewards_api_repository.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';


class CosmicBoostBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IUserAuthenticationApiProvider>(() => UserAuthenticationAPIProvider());
    Get.lazyPut<IUserAuthenticationAPIRepository>(() => UserAuthenticationAPIRepository(userAuthenticationApiProvider: Get.find()));
    
    Get.lazyPut<IRewardsApiProvider>(() => RewardsApiProvider());
    Get.lazyPut<IRewardsAPIRepository>(() => RewardsAPIRepository(
      rewardsApiProvider: Get.find(),
      userAuthenticationAPIRepository: Get.find(),
    ));

    Get.put(CosmicBoostController(rewardsAPIRepository: Get.find()));
  }
}