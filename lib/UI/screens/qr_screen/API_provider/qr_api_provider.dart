import 'package:get/get_connect/connect.dart';
import 'package:neho_app/infrastructure/commons/constants/apis/api_constant.dart';

class QRCodeApiProvider extends GetConnect {

  @override
  void onInit() {
    httpClient.baseUrl = APIConstant.baseUrl;
    httpClient.timeout = const Duration(seconds: 30);
    super.onInit();
  }

  Future<Response<Map<String, dynamic>>>  getMyQRCodes(String token) async {
    return await get(
      '${APIConstant.baseUrl}/qr-code/my-qr-codes',
      headers: {
        'accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
  }
}
