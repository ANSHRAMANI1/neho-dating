import 'package:get/get.dart';
import 'package:neho_app/UI/screens/on_board/onboard_screen_controller.dart';

class OnboardScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(OnboardingController());
  }
}