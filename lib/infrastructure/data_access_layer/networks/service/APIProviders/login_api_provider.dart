import 'dart:convert';
import 'dart:developer';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/apis/api_constant.dart';
import 'package:neho_app/infrastructure/models/requests/complete_profile_request_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

abstract class IUserAuthenticationApiProvider {
  Future<Response<Map<String, dynamic>>> postAuthenticateUser(
    String path,
    Map<String, dynamic> bodyPoints,
  );
  Future<Response<Map<String, dynamic>>> postGoogleLogin(
    String path,
    Map<String, dynamic> bodyPoints,
  );
  Future<Response<Map<String, dynamic>>> postFirebaseTokenForGoogleLogin(
    String path,
    Map<String, dynamic> bodyPoints,
  );
  Future<Response<Map<String, dynamic>>> postAppleLogin(
    String path,
    Map<String, dynamic> bodyPoints,
  );
  Future<Response<Map<String, dynamic>>> postMessage(
    String path,
      FormData messageSendModel,
  );
 Future<Response<Map<String, dynamic>>> sendProfileForVerifyData(
    String path,
      FormData sendProfileForVerifyRequestModel,
  );
 Future<Response<Map<String, dynamic>>> reportsUserResponseData(
    String path,
     Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> registerAuthenticateUser(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> forgotPasswordSendCode(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> resendOTPCode(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> verifyResetOTPCode(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> resetPasswordCall(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> muteConversationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> unMuteConversationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> disappearingMessagesCall(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> pinConversationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  );
  Future<Response<Map<String, dynamic>>> clearConversationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> unPinConversationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> addFavoritesConversationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> removeFavoritesConversationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> unMatchConversationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  );
  Future<Response<Map<String, dynamic>>> getNotificationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  );
  Future<Response<Map<String, dynamic>>> unBlockUserModelCall(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> changePasswordCall(
    String path,
    Map<String, dynamic> bodyPoints,
  );
  Future<Response<Map<String, dynamic>>> blockUserCall(
    String path,
    Map<String, dynamic> bodyPoints,
  );
  Future<Response<Map<String, dynamic>>> deleteMessageCall(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> deviceLogoutCall(
    String path,
    Map<String, dynamic> bodyPoints,
  );
  Future<Response<Map<String, dynamic>>> updateNotificationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> logoutCall(String path);

  Future<Response<Map<String, dynamic>>> verifyOTPCode(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> refreshToken(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> checkUserNameAvailable(String path);

  Future<Response<Map<String, dynamic>>> getProfileData(String path);
  Future<Response<Map<String, dynamic>>> getNotificationSettingData(String path);
  Future<Response<Map<String, dynamic>>> getDevicesData(String path);

  Future<Response<Map<String, dynamic>>> getInterestsData(String path);
  Future<Response<Map<String, dynamic>>> getMutualMatchesData(String path);
  Future<Response<Map<String, dynamic>>> getConversationsListData(String path);
  Future<Response<Map<String, dynamic>>> getMediaListData(String path);
  Future<Response<Map<String, dynamic>>> getConversationsDetailData(String path);
  Future<Response<Map<String, dynamic>>> getMessagesListData(String path);

  Future<Response<Map<String, dynamic>>> getValuesData(String path);

  Future<Response<Map<String, dynamic>>> getUserData(String path);
  Future<Response<Map<String, dynamic>>> getCompareMatchList(String path);

  Future<Response<Map<String, dynamic>>> deleteUserData(String path);

  Future<Response<Map<String, dynamic>>> completeProfileModel(
    String path,
    CompleteProfileRequestModel bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> updateProfileModel(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> getTopMatchData(String path);

  Future<Response<Map<String, dynamic>>> getMatchedUserId(String path);

  Future<Response<Map<String, dynamic>>> postSwipeData(
    String path,
    Map<String, dynamic> bodyPoints,
  );
  Future<Response<Map<String, dynamic>>> startConversationData(
    String path,
    Map<String, dynamic> bodyPoints,
  );
  Future<Response<Map<String, dynamic>>> agoraTokenPostData(
    String path,
    Map<String, dynamic> bodyPoints,
  );
  Future<Response<Map<String, dynamic>>> postContactReport(
    String path,
    Map<String, dynamic> bodyPoints,
  );
  Future<Response<Map<String, dynamic>>> saveCompareMatch(
    String path,
    Map<String, dynamic> bodyPoints,
  );
  Future<Response<Map<String, dynamic>>> sendNotificationData(
    String path,
    Map<String, dynamic> bodyPoints,
  );
  Future<Response<Map<String, dynamic>>> sendCallNotificationData(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> cosmicCompatibilityCompare(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> deductUserRewardsPoints(
    String path,
    Map<String, dynamic> bodyPoints,
  );

  Future<Response<Map<String, dynamic>>> getYouLikeListResponseModel(String path);
  Future<Response<Map<String, dynamic>>> getLikesYouListResponseModel(String path);
  Future<Response<Map<String, dynamic>>> getDailyCosmicTip(String path);
  Future<Response<Map<String, dynamic>>> getSearchUsers(String path);
  Future<Response<Map<String, dynamic>>> admitRewardsPoints(String path);

}

class UserAuthenticationAPIProvider extends GetConnect
    implements IUserAuthenticationApiProvider {
  @override
  void onInit() {
    httpClient.baseUrl = APIConstant.baseUrl;

    httpClient.timeout = const Duration(seconds: 30);
    super.onInit();
  }

  @override
  Future<Response<Map<String, dynamic>>> postAuthenticateUser(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async =>
      await post(path, jsonEncode(bodyPoints), contentType: "application/json");

  @override
  Future<Response<Map<String, dynamic>>> postGoogleLogin(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async =>
      await post(path, jsonEncode(bodyPoints), contentType: "application/json");

  @override
  Future<Response<Map<String, dynamic>>> postFirebaseTokenForGoogleLogin(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async =>
      await post(path, jsonEncode(bodyPoints), contentType: "application/json");

  @override
  Future<Response<Map<String, dynamic>>> postAppleLogin(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async =>
      await post(path, jsonEncode(bodyPoints), contentType: "application/json");

  @override
  Future<Response<Map<String, dynamic>>> registerAuthenticateUser(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async =>
      await post(path, jsonEncode(bodyPoints), contentType: "application/json");

  @override
  Future<Response<Map<String, dynamic>>> forgotPasswordSendCode(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async =>
      await post(path, jsonEncode(bodyPoints), contentType: "application/json");

  @override
  Future<Response<Map<String, dynamic>>> resendOTPCode(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async =>
      await post(path, jsonEncode(bodyPoints), contentType: "application/json");

  @override
  Future<Response<Map<String, dynamic>>> verifyResetOTPCode(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async =>
      await post(path, jsonEncode(bodyPoints), contentType: "application/json");

  @override
  Future<Response<Map<String, dynamic>>> resetPasswordCall(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async =>
      await post(path, jsonEncode(bodyPoints), contentType: "application/json");

  @override
  Future<Response<Map<String, dynamic>>> muteConversationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async
  { String authToken = await SharedPreferenceService.getAuthToken;
  return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
      contentType: "application/json",
  );
}
  @override
  Future<Response<Map<String, dynamic>>> unMuteConversationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async
  { String authToken = await SharedPreferenceService.getAuthToken;
  return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
      contentType: "application/json",
  );
}
  @override
  Future<Response<Map<String, dynamic>>> disappearingMessagesCall(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async
  { String authToken = await SharedPreferenceService.getAuthToken;
  return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
      contentType: "application/json",
  );
}
  @override
  Future<Response<Map<String, dynamic>>> pinConversationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async
  { String authToken = await SharedPreferenceService.getAuthToken;
  return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
      contentType: "application/json",
  );
}
@override
  Future<Response<Map<String, dynamic>>> clearConversationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async
  { String authToken = await SharedPreferenceService.getAuthToken;
  return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
      contentType: "application/json",
  );
}
  @override
  Future<Response<Map<String, dynamic>>> unPinConversationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async
  { String authToken = await SharedPreferenceService.getAuthToken;
  return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
      contentType: "application/json",
  );
}
  @override
  Future<Response<Map<String, dynamic>>> addFavoritesConversationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async
  { String authToken = await SharedPreferenceService.getAuthToken;
  return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
      contentType: "application/json",
  );
}
  @override
  Future<Response<Map<String, dynamic>>> removeFavoritesConversationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async
  { String authToken = await SharedPreferenceService.getAuthToken;

  return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
      contentType: "application/json",
  );
}
@override
  Future<Response<Map<String, dynamic>>> unMatchConversationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async
  { String authToken = await SharedPreferenceService.getAuthToken;
  return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
      contentType: "application/json",
  );
}
@override
  Future<Response<Map<String, dynamic>>> getNotificationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async
  { String authToken = await SharedPreferenceService.getAuthToken;
  return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
      contentType: "application/json",
  );
}
@override
  Future<Response<Map<String, dynamic>>> unBlockUserModelCall(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async
  { String authToken = await SharedPreferenceService.getAuthToken;

  return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
      contentType: "application/json",
  );
}


  @override
  Future<Response<Map<String, dynamic>>> changePasswordCall(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
      contentType: "application/json",
    );
  }

  @override
  Future<Response<Map<String, dynamic>>> blockUserCall(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
      contentType: "application/json",
    );
  }
  @override
  Future<Response<Map<String, dynamic>>> deleteMessageCall(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    // return await delete(
    //   path,
    //   query: {"delete_type":"delete_for_everyone"},
    //   headers: {"Authorization": "Bearer $authToken"},
    //   contentType: "application/json",
    // );


    return await request(
      path,
      'DELETE',
      body: jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
      contentType: "application/json",
    );
  }

  @override
  Future<Response<Map<String, dynamic>>> deviceLogoutCall(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
      contentType: "application/json",
    );
  }
  @override
  Future<Response<Map<String, dynamic>>> updateNotificationCall(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await put(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},contentType: "application/json"
    );
  }
  @override
  Future<Response<Map<String, dynamic>>> logoutCall(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await post(
      path,
      {},
      headers: {"Authorization": "Bearer $authToken"},
      contentType: "application/json",
    );
  }

  @override
  Future<Response<Map<String, dynamic>>> verifyOTPCode(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async =>
      await post(path, jsonEncode(bodyPoints), contentType: "application/json");

  @override
  Future<Response<Map<String, dynamic>>> refreshToken(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async =>
      await post(path, jsonEncode(bodyPoints), contentType: "application/json");

  @override
  Future<Response<Map<String, dynamic>>> checkUserNameAvailable(
    String path,
  ) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }

  @override
  Future<Response<Map<String, dynamic>>> getProfileData(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }
  @override
  Future<Response<Map<String, dynamic>>> getNotificationSettingData(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }
  @override
  Future<Response<Map<String, dynamic>>> getDevicesData(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }

  @override
  Future<Response<Map<String, dynamic>>> completeProfileModel(
    String path,
    CompleteProfileRequestModel bodyPoints,
  ) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
    );
  }
  @override
  Future<Response<Map<String, dynamic>>> postMessage(
      String path,
      FormData messageSendModel
      ) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await post(
      path,
      messageSendModel,
      headers: {"Authorization": "Bearer $authToken"},
      decoder: (body) => body,
    );
  }
 @override
  Future<Response<Map<String, dynamic>>> sendProfileForVerifyData(
      String path,
      FormData sendProfileForVerifyRequestModel
      ) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await post(
      path,
      sendProfileForVerifyRequestModel,
      headers: {"Authorization": "Bearer $authToken"},
      decoder: (body) => body,
    );
  }
 @override
  Future<Response<Map<String, dynamic>>> reportsUserResponseData(
     String path,
     Map<String, dynamic>  bodyPoints,
     ) async {
   String authToken = await SharedPreferenceService.getAuthToken;

   return await post(
     path,
     jsonEncode(bodyPoints),
     headers: {"Authorization": "Bearer $authToken"},
   );
  }

  @override
  Future<Response<Map<String, dynamic>>> updateProfileModel(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await put(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
    );
  }

  @override
  Future<Response<Map<String, dynamic>>> getInterestsData(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }
  @override
  Future<Response<Map<String, dynamic>>> getMutualMatchesData(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }
  @override
  Future<Response<Map<String, dynamic>>> getConversationsListData(String path) async {
    log("1111 $path");
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }
  @override
  Future<Response<Map<String, dynamic>>> getMediaListData(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }
  @override
  Future<Response<Map<String, dynamic>>> getConversationsDetailData(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }
@override
  Future<Response<Map<String, dynamic>>> getMessagesListData(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }

  @override
  Future<Response<Map<String, dynamic>>> getValuesData(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }

  @override
  Future<Response<Map<String, dynamic>>> getUserData(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }
  @override
  Future<Response<Map<String, dynamic>>> getCompareMatchList(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }

  @override
  Future<Response<Map<String, dynamic>>> deleteUserData(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await delete(path, headers: {"Authorization": "Bearer $authToken"});
  }

  @override
  Future<Response<Map<String, dynamic>>> getTopMatchData(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }

  @override
  Future<Response<Map<String, dynamic>>> getMatchedUserId(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }

  @override
  Future<Response<Map<String, dynamic>>> postSwipeData(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
    );
  }
  @override
  Future<Response<Map<String, dynamic>>> startConversationData(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
    );
  }
  @override
  Future<Response<Map<String, dynamic>>> agoraTokenPostData(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
    );
  }
  @override
  Future<Response<Map<String, dynamic>>> postContactReport(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
    );
  }
  @override
  Future<Response<Map<String, dynamic>>> saveCompareMatch(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
    );
  }
  @override
  Future<Response<Map<String, dynamic>>> sendNotificationData(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
    );
  }
  @override
  Future<Response<Map<String, dynamic>>> sendCallNotificationData(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
    );
  }

  @override
  Future<Response<Map<String, dynamic>>> cosmicCompatibilityCompare(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
    );
  }

  @override
  Future<Response<Map<String, dynamic>>> deductUserRewardsPoints(
    String path,
    Map<String, dynamic> bodyPoints,
  ) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await post(
      path,
      jsonEncode(bodyPoints),
      headers: {"Authorization": "Bearer $authToken"},
    );
  }

  @override
  Future<Response<Map<String, dynamic>>> getYouLikeListResponseModel(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }

  @override
  Future<Response<Map<String, dynamic>>> getLikesYouListResponseModel(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }

  @override
  Future<Response<Map<String, dynamic>>> getDailyCosmicTip(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }

  @override
  Future<Response<Map<String, dynamic>>> getSearchUsers(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }

  @override
  Future<Response<Map<String, dynamic>>> admitRewardsPoints(String path) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    return await get(path, headers: {"Authorization": "Bearer $authToken"});
  }

}
