import 'dart:convert';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/apis/api_constant.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

abstract class IRewardsApiProvider {
  Future<Response<Map<String, dynamic>>> postAddBoosts(
    String path,
    Map<String, dynamic> body,
  );
}

class RewardsApiProvider extends GetConnect implements IRewardsApiProvider {
  @override
  void onInit() {
    httpClient.baseUrl = APIConstant.baseUrl;
    httpClient.timeout = const Duration(seconds: 30);
    super.onInit();
  }

  @override
  Future<Response<Map<String, dynamic>>> postAddBoosts(
    String path,
    Map<String, dynamic> body,
  ) async {
    String authToken = await SharedPreferenceService.getAuthToken;
    return await post(
      path,
      jsonEncode(body),
      headers: {"Authorization": "Bearer $authToken"},
      contentType: "application/json",
    );
  }
}
