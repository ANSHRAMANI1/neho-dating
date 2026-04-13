import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';

class ConnectivityService extends GetxService {
  Rx<ConnectivityResult> connectivityResult = ConnectivityResult.mobile.obs;

  @override
  void onInit() {
    super.onInit();
    Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> result) {
      connectivityResult.value = result[0];
    });
  }

  bool get hasInternet => connectivityResult.value != ConnectivityResult.none;
}
