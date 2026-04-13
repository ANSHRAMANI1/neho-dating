import 'package:get/get.dart';
import 'package:neho_app/UI/screens/other_user_profile/other_user_profile_controller.dart';

class OtherUserProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(OtherUserProfileController(authenticationAPIRepository: Get.find()));
  }
}