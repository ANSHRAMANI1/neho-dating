import 'package:get/get.dart';
import 'package:neho_app/UI/screens/qr_screen/qr_controller.dart';

class QRBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QrController>(() => QrController());
  }
}