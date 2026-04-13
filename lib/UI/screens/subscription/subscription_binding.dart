import 'package:get/get.dart';

import 'package:neho_app/UI/screens/subscription/subscription_controller.dart';

class SubscriptionScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SubscriptionController());
  }
}