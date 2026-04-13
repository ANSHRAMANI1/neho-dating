import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/apis/api_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIProviders/login_api_provider.dart';
import 'package:neho_app/infrastructure/models/requests/complete_profile_request_model.dart';
import 'package:neho_app/infrastructure/models/responses/admit_rewards_points_model.dart';
import 'package:neho_app/infrastructure/models/responses/complete_profile_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/contact_report_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/daily_cosmic_tip_model.dart';
import 'package:neho_app/infrastructure/models/responses/deduct_user_rewards_points_model.dart';
import 'package:neho_app/infrastructure/models/responses/firebase_google_token_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/get_compare_match_list_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/get_notification_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/get_you_like_model.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/matched_user_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/partner_compatibility_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/registration_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/report_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/resend_otp_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/save_compare_match_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/search_users_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/send_notification_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/swipe_user_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/verify_reset_otp_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

import '../../../../models/responses/agora_token_response_model.dart';
import '../../../../models/responses/conversations_detail_response_model.dart';
import '../../../../models/responses/conversations_list_response_model.dart';
import '../../../../models/responses/devices_data_response_model.dart';
import '../../../../models/responses/interest_data_response_model.dart';
import '../../../../models/responses/matual_matches_data_response_model.dart';
import '../../../../models/responses/media_data_response_model.dart';
import '../../../../models/responses/message_send_response_model.dart';
import '../../../../models/responses/messages_list_response_model.dart';
import '../../../../models/responses/notification_setting_data_response_model.dart';
import '../../../../models/responses/profile_data_response_model.dart';
import '../../../../models/responses/start_conversation_response_model.dart';
import '../../../../models/responses/user_data_response_model.dart';
import '../../../../models/responses/values_data_response_model.dart';

abstract class IUserAuthenticationAPIRepository {
  Future<LoginResponseModel?> postAuthenticationUserRepo({
    required BuildContext context,
    required Map<String, dynamic> loginRequestModel,
  });
  Future<LoginResponseModel?> postGoogleLoginRepo({
    required BuildContext context,
    required Map<String, dynamic> loginRequestModel,
  });
  Future<FirebaseGoogleResponseModel?> postFirebaseTokenForLogInRepo({
    required BuildContext context,
    required Map<String, dynamic> postFirebaseTokenRequestModel,
  });
  Future<LoginResponseModel?> postAppleLoginRepo({
    required BuildContext context,
    required Map<String, dynamic> loginRequestModel,
  });
  Future<MessageSendResponseModel?> postMessageRepo({
    required BuildContext context,
    required FormData messageSendModel,
  });

  Future<RegistrationResponseModel?> registerAuthenticateUserRepo({
    required BuildContext context,
    required Map<String, dynamic> registerRequestModel,
  });

  Future<RegistrationResponseModel?> forgotPasswordSendCodeRepo({
    required BuildContext context,
    required Map<String, dynamic> forgotPasswordSendCodeRequestModel,
  });

  Future<ResendOtpResponseModel?> resendOTPCodeRepo({
    required BuildContext context,
    required Map<String, dynamic> resendOTPCodeRequestModel,
  });

  Future<VerifyOtpResponseModel?> verifyResetOTPCodeRepo({
    required BuildContext context,
    required Map<String, dynamic> verifyResetOTPCodeRequestModel,
  });

  Future<LoginResponseModel?> verifyOTPCodeRepo({
    required BuildContext context,
    required Map<String, dynamic> verifyOTPCodeRequestModel,
  });

  Future<bool?> refreshTokenRepo({required BuildContext context});

  Future<Map<String, dynamic>?> resetPasswordCallRepo({
    required BuildContext context,
    required Map<String, dynamic> resetPasswordRequestModel,
  });

  Future<Map<String, dynamic>?> changePasswordCallRepo({
    required BuildContext context,
    required Map<String, dynamic> changePasswordRequestModel,
  });
  Future<Map<String, dynamic>?> blockUserCallRepo({
    required BuildContext context,
    required Map<String, dynamic> blockUserRequestModel,
  });
  Future<Map<String, dynamic>?> deleteMessageCallRepo({
    required BuildContext context,
    required Map<String, dynamic> deleteMessageRequestModel,required String messageId
  });
  Future<Map<String, dynamic>?> logoutCallRepo({required BuildContext context});

  Future<Map<String, dynamic>?> deviceLogoutCallRepo({
    required BuildContext context,
    required Map<String, dynamic> deviceLogoutRequestModel,
  });

  Future<Map<String, dynamic>?> updateNotificationCallRepo({
    required BuildContext context,
    required Map<String, dynamic> updateNotificationRequestModel,
  });

  Future<Map<String, dynamic>?> checkUserNameAvailableRepo({
    required BuildContext context,
    required String userName,
  });

  Future<CompleteProfileResponseModel?> completeProfileModelRepo({
    required BuildContext context,
    required CompleteProfileRequestModel completeProfileRequestModel,
  });

  Future<UserDataModel?> updateProfileModelRepo({
    required BuildContext context,
    required Map<String, dynamic> updateProfileRequestModel,
  });

  Future<ProfileDataResponseModel?> getProfileDataRepo({
    required BuildContext context,
  });

  Future<NotificationSettingDataResponseModel?> getNotificationSettingRepo({
    required BuildContext context,
  });
  Future<GetNotificationResponseModel?> getNotificationsCallRepo({
    required BuildContext context, required String cursor,
    required int limit,});
  Future<DevicesDataResponseModel?> getDevicesDataRepo({
    required BuildContext context,
  });

  Future<InterestDataResponseModel?> getInterestsDataRepo({
    required BuildContext context,
  });
  Future<MutualMatchesResponseModel?> getMutualMatchesDataRepo({
    required BuildContext context,
  });
  Future<ConversationsListResponseModel?> getConversationsListDataRepo({
    required BuildContext context,required String cursor,
    required int limit,
  });
  Future<ConversationsDetailResponseModel?> getConversationsDetailDataRepo({
    required BuildContext context,required String conversationId,
  });

  Future<Conversation?> getUserConversation({
    required BuildContext context,required String conversationId,
  });
  Future<MessagesListResponseModel?> getMessagesListDataRepo({
    required BuildContext context,
    required String conversationId,
    String? beforeMessageId,
    int? limit,
  });
  Future<ValuesDataResponseModel?> getValuesDataRepo({
    required BuildContext context,
  });

  Future<UserDataResponseModel?> getUserDataRepo({
    required BuildContext context,
  });
  Future<GetCompareMatchListResponseModel?> getCompareMatchListRepo({
    required BuildContext context,
  });
  Future<Map<String, dynamic>?> deleteUserDataRepo({
    required BuildContext context,
  });

  Future<MatchedUsersResponseModel?> getTopMatchedUsersDataRepo({
    required BuildContext context,
    required String paramString,
  });

  Future<MatchedUserModel?> getMatchedUserData({
    required BuildContext context,
    required String matchedUserId,
  });

  Future<SwipeUserResponseModel?> postSwipeDataRepo({
    required BuildContext context,
    required Map<String, dynamic> postSwipeRequestModel,
  });
  // Future<ProfileForVerifyResponseModel?> sendProfileForVerifyDataRepo({
  //   required BuildContext context,
  //   required FormData sendProfileForVerifyRequestModel,
  // });
  Future<ReportResponseModel?> reportsUserDataRepo({
    required BuildContext context,
    required Map<String, dynamic> reportsUserRequestModel,bool? cotextPerfect
  });
  Future<SaveCompareMatchResponseModel?> saveCompareMatchRepo({
    required BuildContext context,
    required Map<String, dynamic> saveCompareMatchRequestModel,
  });
  Future<StartConversationResponseModel?> startConversationDataRepo({
    required BuildContext context,
    required Map<String, dynamic> postStartConversationRequestModel,
  });
  Future<AgoraTokenResponseModel?> agoraTokenPostDataRepo({
    required BuildContext context,
    required Map<String, dynamic> agoraTokenPostDataRepoRequestModel,
  });
  Future<PostContactReportResponseModel?> postContactReportRepo({
    required BuildContext context,
    required Map<String, dynamic> postContactReportRequestModel,
  });
  Future<SendNotificationResponseModel?> sendNotificationDataRepo({
    required BuildContext context,
    required Map<String, dynamic> sendNotificationDataRepoRepoRequestModel,
  });
  Future<SendNotificationResponseModel?> sendCallNotificationDataRepo({
    required BuildContext context,
    required Map<String, dynamic> sendCallNotificationDataRepoRepoRequestModel,
  });

  Future<PartnerCompatibilityResponseModel?> cosmicCompatibilityCompareRepo({
    required BuildContext context,
    required Map<String, dynamic> cosmicCompatibilityCompareRequestModel,
  });

  Future<DeductUserRewardsPointsModel?> deductUserRewardsPointsRepo({
    required BuildContext context,
    required Map<String, dynamic> deductUserRewardsPointsRepoRequestModel,
  });

  Future<GetYouLikeModel?> getYouLikeListResponseModelRepo({
    required BuildContext context,
    required String page,
  });

  Future<GetYouLikeModel?> getLikesYouListResponseModelRepo({
    required BuildContext context,
    required String page,
  });

  Future<DailyCosmicTipModel?> getDailyCosmicTipRepo({
    required BuildContext context,
  });

  Future<SearchUsersResponseModel?> getSearchUsersRepo({
    required BuildContext context,
    required String paramString,
  });

  Future<AdmitRewardPointsModel?> admitRewardsPointsRepo({
    required BuildContext context
  });

  Future<Map<String, dynamic>?> muteConversationCallRepo({
    required BuildContext context,
    required Map<String, dynamic> muteConversationCallRequestModel,required String conversationId
  });
  Future<Map<String, dynamic>?> unMuteConversationCallRepo({
    required BuildContext context,
    required String conversationId
  });
  Future<Map<String, dynamic>?> disappearingMessagesCallRepo({
    required BuildContext context,
    required Map<String, dynamic> muteConversationCallRequestModel,required String conversationId
  });
  Future<Map<String, dynamic>?> pinConversationCallRepo({
    required BuildContext context,
    required String conversationId
  });
  Future<Map<String, dynamic>?> clearConversationCallRepo({
    required BuildContext context,
    required String conversationId
  });
  Future<Map<String, dynamic>?> unPinConversationCallRepo({
    required BuildContext context,
    required String conversationId
  });
  Future<Map<String, dynamic>?> addFavoritesConversationCallRepo({
    required BuildContext context,
    required String conversationId
  });
  Future<Map<String, dynamic>?> removeFavoritesConversationCallRepo({
    required BuildContext context,
    required String conversationId
  });
  Future<Map<String, dynamic>?> unMatchConversationCallRepo({
    required BuildContext context,
    required String conversationId
  });
  Future<Map<String, dynamic>?> unBlockUserCallRepo({
    required BuildContext context,
    required String userId
  });
  getMediaListDataRepo({
    required BuildContext context,required String conversationId,required String fileType,
  });
}

class UserAuthenticationAPIRepository
    implements IUserAuthenticationAPIRepository {
  final IUserAuthenticationApiProvider userAuthenticationApiProvider;

  UserAuthenticationAPIRepository({
    required this.userAuthenticationApiProvider,
  });

  @override
  Future<LoginResponseModel?> postGoogleLoginRepo({
    required BuildContext context,
    required Map<String, dynamic> loginRequestModel,
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final googleLoginModelResult = await userAuthenticationApiProvider
        .postGoogleLogin(APIConstant.googleLoginAPIEP, loginRequestModel);

    if (googleLoginModelResult.statusCode != null &&
        googleLoginModelResult.statusCode == 200) {
      return loginResponseModelFromJson(
        jsonEncode(googleLoginModelResult.body!),
      );
    } else {
      if (context.mounted) {
        if (googleLoginModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${googleLoginModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<FirebaseGoogleResponseModel?> postFirebaseTokenForLogInRepo({
    required BuildContext context,
    required Map<String, dynamic> postFirebaseTokenRequestModel,
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final postFirebaseTokenModelResult = await userAuthenticationApiProvider
        .postFirebaseTokenForGoogleLogin(APIConstant.firebaseTokenBYLoginAPIEP, postFirebaseTokenRequestModel);

    if (postFirebaseTokenModelResult.statusCode != null &&
        postFirebaseTokenModelResult.statusCode == 200) {
      return firebaseGoogleResponseModelFromJson(
        jsonEncode(postFirebaseTokenModelResult.body!),
      );
    } else {
      if (context.mounted) {
        if (postFirebaseTokenModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
            "${postFirebaseTokenModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }
  @override
  Future<LoginResponseModel?> postAppleLoginRepo({
    required BuildContext context,
    required Map<String, dynamic> loginRequestModel,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final appleLoginModelResult = await userAuthenticationApiProvider
        .postAppleLogin(APIConstant.appleLoginAPIEP, loginRequestModel);

    if (appleLoginModelResult.statusCode != null &&
        appleLoginModelResult.statusCode == 200) {
      return loginResponseModelFromJson(
        jsonEncode(appleLoginModelResult.body!),
      );
    } else {
      if (context.mounted) {
        if (appleLoginModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${appleLoginModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<Map<String, dynamic>?> resetPasswordCallRepo({
    required BuildContext context,
    required Map<String, dynamic> resetPasswordRequestModel,
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final resetPasswordModelResult = await userAuthenticationApiProvider
        .resetPasswordCall(
          APIConstant.resetPasswordAPIEP,
          resetPasswordRequestModel,
        );

    if (resetPasswordModelResult.statusCode != null &&
        resetPasswordModelResult.statusCode == 200) {
      return resetPasswordModelResult.body;
    } else {
      if (context.mounted) {
        if (resetPasswordModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${resetPasswordModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<Map<String, dynamic>?> changePasswordCallRepo({
    required BuildContext context,
    required Map<String, dynamic> changePasswordRequestModel,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    final changePasswordModelResult = await userAuthenticationApiProvider
        .changePasswordCall(
          APIConstant.changePasswordAPIEP,
          changePasswordRequestModel,
        );

    if (changePasswordModelResult.statusCode != null &&
        changePasswordModelResult.statusCode == 200) {
      log("changePasswordModelResult.body : ${changePasswordModelResult.body}");
      return changePasswordModelResult.body;
    } else {
      if (context.mounted) {
        if (changePasswordModelResult.body?["detail"] != null) {
          log("message : ${changePasswordModelResult.body?["detail"]}");
          log(("message: ${changePasswordModelResult.body.toString()}"));
          MethodConstants.showCustomToastNotification(
            message:
                "${changePasswordModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          log("Something went wrong");
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<Map<String, dynamic>?> blockUserCallRepo({
    required BuildContext context,
    required Map<String, dynamic> blockUserRequestModel,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    final blockUserModelResult = await userAuthenticationApiProvider
        .blockUserCall(
          APIConstant.blockUserAPIEP,
      blockUserRequestModel,
        );

    if (blockUserModelResult.statusCode != null &&
        blockUserModelResult.statusCode == 200) {
      log("blockUserModelResult.body : ${blockUserModelResult.body}");
      return blockUserModelResult.body;
    } else if (blockUserModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return blockUserCallRepo(context: context,blockUserRequestModel: blockUserRequestModel);
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    }else {
      if (context.mounted) {
        if (blockUserModelResult.body?["detail"] != null) {
          log("message : ${blockUserModelResult.body?["detail"]}");
          log(("message: ${blockUserModelResult.body.toString()}"));
          MethodConstants.showCustomToastNotification(
            message:
                "${blockUserModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          log("Something went wrong");
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }
  @override
  Future<Map<String, dynamic>?> deleteMessageCallRepo({
    required BuildContext context,
    required Map<String, dynamic> deleteMessageRequestModel,required String messageId
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    final deleteMessageModelResult = await userAuthenticationApiProvider
        .deleteMessageCall(
      "${APIConstant.deleteMessageAPIEP}/$messageId",
      deleteMessageRequestModel,
        );

    if (deleteMessageModelResult.statusCode != null &&
        deleteMessageModelResult.statusCode == 200) {
      log("deleteMessageModelResult.body : ${deleteMessageModelResult.body}");
      Get.back();
      return deleteMessageModelResult.body;

    }else if (deleteMessageModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return deleteMessageCallRepo(context: context,messageId:messageId,deleteMessageRequestModel: deleteMessageRequestModel);
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    }
    else {
      if (context.mounted) {
        if (deleteMessageModelResult.body?["detail"] != null) {

          MethodConstants.showCustomToastNotification(
            message:
                "${deleteMessageModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          log("Something went wrong");
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<Map<String, dynamic>?> logoutCallRepo({
    required BuildContext context,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    final logoutCallResult = await userAuthenticationApiProvider.logoutCall(
      APIConstant.logoutAPIEP,
    );

    if (logoutCallResult.statusCode != null &&
        logoutCallResult.statusCode == 200) {
      log("logoutModelResult.body : ${logoutCallResult.body}");
      return logoutCallResult.body;
    } else {
      if (context.mounted) {
        if (logoutCallResult.body?["detail"] != null) {
          log("message : ${logoutCallResult.body?["detail"]}");
          log(("message: ${logoutCallResult.body.toString()}"));
          MethodConstants.showCustomToastNotification(
            message:
                "${logoutCallResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          log("Something went wrong");
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<Map<String, dynamic>?> deviceLogoutCallRepo({
    required BuildContext context,
    required Map<String, dynamic> deviceLogoutRequestModel,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    final deviceLogoutCallResult = await userAuthenticationApiProvider
        .deviceLogoutCall(
          APIConstant.deviceLogoutAPIEP,
          deviceLogoutRequestModel,
        );

    if (deviceLogoutCallResult.statusCode != null &&
        deviceLogoutCallResult.statusCode == 200) {
      log("deviceLogoutCallResult.body : ${deviceLogoutCallResult.body}");
      return deviceLogoutCallResult.body;
    } else {
      log(
        "deviceLogoutCallResult.status code : ${deviceLogoutCallResult.statusCode}",
      );
      log(
        "deviceLogoutCallResult.status code : ${deviceLogoutCallResult.body}",
      );

      if (context.mounted) {
        if (deviceLogoutCallResult.body?["detail"] != null) {
          log("message : ${deviceLogoutCallResult.body?["detail"]}");
          log(("message: ${deviceLogoutCallResult.body.toString()}"));
          MethodConstants.showCustomToastNotification(
            message:
                "${deviceLogoutCallResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          log("Something went wrong");
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<Map<String, dynamic>?> updateNotificationCallRepo({
    required BuildContext context,
    required Map<String, dynamic> updateNotificationRequestModel,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    final updateNotificationCallResult = await userAuthenticationApiProvider
        .updateNotificationCall(
          APIConstant.updateNotificationSettingDataAPIEP,
          updateNotificationRequestModel,
        );

    if (updateNotificationCallResult.statusCode != null &&
        updateNotificationCallResult.statusCode == 200) {
      log(
        "updateNotificationCallResult.body : ${updateNotificationCallResult.body}",
      );
      return updateNotificationCallResult.body;
    } else {
      if (context.mounted) {
        if (updateNotificationCallResult.body?["detail"] != null) {
          log("message : ${updateNotificationCallResult.body?["detail"]}");
          log(("message: ${updateNotificationCallResult.body.toString()}"));
          MethodConstants.showCustomToastNotification(
            message:
                "${updateNotificationCallResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          log("Something went wrong");
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<bool?> refreshTokenRepo({required BuildContext context}) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    String refreshToken = await SharedPreferenceService.getRefreshToken;
    final refreshTokenRequestModelResult = await userAuthenticationApiProvider
        .refreshToken(APIConstant.refreshTokenAPIEP, {
          "refresh_token": refreshToken,
        });

    log(
      "refreshTokenRequestModelResult.statusCode : ${refreshTokenRequestModelResult.statusCode}",
    );

    if (refreshTokenRequestModelResult.statusCode != null &&
        refreshTokenRequestModelResult.statusCode == 200) {
      if (refreshTokenRequestModelResult.body?["access_token"] != null &&
          refreshTokenRequestModelResult.body?["access_token"].isNotEmpty) {
        await SharedPreferenceService.saveAuthToken(
          refreshTokenRequestModelResult.body?["access_token"],
        );

        String newToken = await SharedPreferenceService.getAuthToken;

        log(
          "new Token : ${refreshTokenRequestModelResult.body?["access_token"]}",
        );
        log("new Token shared : $newToken");
        return true;
      } else {
        return false;
      }
    } else {
      if (context.mounted) {
        if (refreshTokenRequestModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${refreshTokenRequestModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }

      await SharedPreferenceService.clearPreference();
      Get.offAllNamed(RoutesConstants.loginScreen);
      return false;
    }
  }

  @override
  Future<LoginResponseModel?> verifyOTPCodeRepo({
    required BuildContext context,
    required Map<String, dynamic> verifyOTPCodeRequestModel,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final verifyOTPCodeModelResult = await userAuthenticationApiProvider
        .verifyOTPCode(APIConstant.verifyOTPAPIEP, verifyOTPCodeRequestModel);

    if (verifyOTPCodeModelResult.statusCode != null &&
        verifyOTPCodeModelResult.statusCode == 200) {
      return loginResponseModelFromJson(
        jsonEncode(verifyOTPCodeModelResult.body!),
      );
    } else {
      if (context.mounted) {
        if (verifyOTPCodeModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${verifyOTPCodeModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<ResendOtpResponseModel?> resendOTPCodeRepo({
    required BuildContext context,
    required Map<String, dynamic> resendOTPCodeRequestModel,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final resendOTPCodeResponseModelResult = await userAuthenticationApiProvider
        .resendOTPCode(APIConstant.resendOTPAPIEP, resendOTPCodeRequestModel);

    if (resendOTPCodeResponseModelResult.statusCode != null &&
        resendOTPCodeResponseModelResult.statusCode == 200) {
      return resendOtpResponseModelFromJson(
        jsonEncode(resendOTPCodeResponseModelResult.body!),
      );
    } else {
      if (context.mounted) {
        if (resendOTPCodeResponseModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${resendOTPCodeResponseModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<VerifyOtpResponseModel?> verifyResetOTPCodeRepo({
    required BuildContext context,
    required Map<String, dynamic> verifyResetOTPCodeRequestModel,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final verifyOtpResponseModelResult = await userAuthenticationApiProvider
        .verifyResetOTPCode(
          APIConstant.verifyResetOTPAPIEP,
          verifyResetOTPCodeRequestModel,
        );

    if (verifyOtpResponseModelResult.statusCode != null &&
        verifyOtpResponseModelResult.statusCode == 200) {
      return verifyOtpResponseModelFromJson(
        jsonEncode(verifyOtpResponseModelResult.body!),
      );
    } else {
      if (context.mounted) {
        if (verifyOtpResponseModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${verifyOtpResponseModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<RegistrationResponseModel?> forgotPasswordSendCodeRepo({
    required BuildContext context,
    required Map<String, dynamic> forgotPasswordSendCodeRequestModel,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final forgotPasswordResponseModelResult =
        await userAuthenticationApiProvider.forgotPasswordSendCode(
          APIConstant.forgotPasswordAPIEP,
          forgotPasswordSendCodeRequestModel,
        );

    if (forgotPasswordResponseModelResult.statusCode != null &&
        forgotPasswordResponseModelResult.statusCode == 200) {
      return registrationResponseModelFromJson(
        jsonEncode(forgotPasswordResponseModelResult.body!),
      );
    } else {
      if (context.mounted) {
        if (forgotPasswordResponseModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${forgotPasswordResponseModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<RegistrationResponseModel?> registerAuthenticateUserRepo({
    required BuildContext context,
    required Map<String, dynamic> registerRequestModel,
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final registrationResponseModelResult = await userAuthenticationApiProvider
        .registerAuthenticateUser(
          APIConstant.registerAPIEP,
          registerRequestModel,
        );

    if (registrationResponseModelResult.statusCode != null &&
        registrationResponseModelResult.statusCode == 201) {
      return registrationResponseModelFromJson(
        jsonEncode(registrationResponseModelResult.body!),
      );
    } else {
      if (context.mounted) {
        if (registrationResponseModelResult.body?["detail"] != null) {
          log("message : ${registrationResponseModelResult.body?["detail"]}");
          MethodConstants.showCustomToastNotification(
            message:
                "${registrationResponseModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<LoginResponseModel?> postAuthenticationUserRepo({
    required BuildContext context,
    required Map<String, dynamic> loginRequestModel,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final authenticateUserModelResult = await userAuthenticationApiProvider
        .postAuthenticateUser(APIConstant.loginAPIEP, loginRequestModel);

    if (authenticateUserModelResult.statusCode != null &&
        authenticateUserModelResult.statusCode == 200) {
      log(
        "authenticateUserModelResult.body : ${authenticateUserModelResult.body}",
      );

      return loginResponseModelFromJson(
        jsonEncode(authenticateUserModelResult.body!),
      );
    } else {
      if (context.mounted) {
        if (authenticateUserModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${authenticateUserModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<MessageSendResponseModel?> postMessageRepo({
    required BuildContext context,
    required FormData messageSendModel,
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final messageSendModelResult = await userAuthenticationApiProvider
        .postMessage(APIConstant.messagesSendAPIEP, messageSendModel);

    if (messageSendModelResult.statusCode != null &&
        messageSendModelResult.statusCode == 201) {
      log(
        "messageSendModelResult.body : ${messageSendModelResult.body}",
      );

      try {
        // ✅ Create String variable first
        String jsonString;

        if (messageSendModelResult.body is String) {
          // Cast to String
          jsonString = messageSendModelResult.body as String;
          log("⚠️ Response is String");
        } else {
          // Convert Map to String
          jsonString = jsonEncode(messageSendModelResult.body);
          log("✅ Response is Map, converted to String");
        }

        // Now pass String variable
        return messageSendResponseModelFromJson(jsonString);

      } catch (e) {
        log("❌ Parse error: $e");
        return null;
      }
      // return messageSendResponseModelFromJson(
      //   jsonEncode(messageSendModelResult.body!),
      // );
    } else if (messageSendModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return postMessageRepo(
                context: context,
                messageSendModel : messageSendModel
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    }else {
      if (context.mounted) {
        if (messageSendModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${messageSendModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<Map<String, dynamic>?> checkUserNameAvailableRepo({
    required BuildContext context,
    required String userName,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final checkUserNameModelResult = await userAuthenticationApiProvider
        .checkUserNameAvailable("${APIConstant.checkUserNameAPIEP}/$userName");

    if (checkUserNameModelResult.statusCode != null &&
        checkUserNameModelResult.statusCode == 200) {
      return checkUserNameModelResult.body!;
    } else if (checkUserNameModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return checkUserNameAvailableRepo(
              context: context,
              userName: userName,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (checkUserNameModelResult.body?["message"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${checkUserNameModelResult.body?["message"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<CompleteProfileResponseModel?> completeProfileModelRepo({
    required BuildContext context,
    required CompleteProfileRequestModel completeProfileRequestModel,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final completeProfileModelResult = await userAuthenticationApiProvider
        .completeProfileModel(
          APIConstant.completeProfileAPIEP,
          completeProfileRequestModel,
        );

    log(
      "completeProfileModelResult : ${jsonEncode(completeProfileModelResult.body!)}",
    );

    if (completeProfileModelResult.statusCode != null &&
        completeProfileModelResult.statusCode == 200) {
      return completeProfileResponseModelFromJson(
        jsonEncode(completeProfileModelResult.body),
      );
    } else if (completeProfileModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return completeProfileModelRepo(
              context: context,
              completeProfileRequestModel: completeProfileRequestModel,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (completeProfileModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${completeProfileModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<UserDataModel?> updateProfileModelRepo({
    required BuildContext context,
    required Map<String, dynamic> updateProfileRequestModel,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    final updateProfileModelResult = await userAuthenticationApiProvider
        .updateProfileModel(
          APIConstant.updateProfileDataAPIEP,
          updateProfileRequestModel,
        );
    log("$updateProfileRequestModel");
    log(
      "updateProfileModelResult ${updateProfileModelResult.statusCode}: ${jsonEncode(updateProfileModelResult.body!)}",
    );

    if (updateProfileModelResult.statusCode != null &&
        updateProfileModelResult.statusCode == 200) {
      return UserDataModel.fromJson(updateProfileModelResult.body?["user"]);
    } else if (updateProfileModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return updateProfileModelRepo(
              context: context,
              updateProfileRequestModel: updateProfileRequestModel,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (updateProfileModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${updateProfileModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<ProfileDataResponseModel?> getProfileDataRepo({
    required BuildContext context,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final getProfileDataModelResult = await userAuthenticationApiProvider
        .getProfileData(APIConstant.getProfileDataAPIEP);

    String authToken = await SharedPreferenceService.getAuthToken;

    log("authToken : $authToken");
    // log("getProfileDataModelResult body : ${getProfileDataModelResult.body!}");
    log(
      "getProfileDataModelResult statusCode : ${getProfileDataModelResult.statusCode}",
    );
    log(
      "getProfileDataModelResult request : ${getProfileDataModelResult.request}",
    );

    if (getProfileDataModelResult.statusCode != null &&
        getProfileDataModelResult.statusCode == 200) {
      return profileDataResponseModelFromJson(
        jsonEncode(getProfileDataModelResult.body),
      );
    } else if (getProfileDataModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getProfileDataRepo(context: context);
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (getProfileDataModelResult.body != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${getProfileDataModelResult.body ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<NotificationSettingDataResponseModel?> getNotificationSettingRepo({
    required BuildContext context,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final getNotificationSettingModelResult =
        await userAuthenticationApiProvider.getNotificationSettingData(
          APIConstant.getNotificationSettingDataAPIEP,
        );

    String authToken = await SharedPreferenceService.getAuthToken;

    log("authToken : $authToken");
    log(
      "getNotificationSettingModelResult body : ${getNotificationSettingModelResult.body!}",
    );
    log(
      "getNotificationSettingModelResult statusCode : ${getNotificationSettingModelResult.statusCode}",
    );
    log(
      "getNotificationSettingModelResult request : ${getNotificationSettingModelResult.request}",
    );

    if (getNotificationSettingModelResult.statusCode != null &&
        getNotificationSettingModelResult.statusCode == 200) {
      return notificationSettingDataResponseModelFromJson(
        jsonEncode(getNotificationSettingModelResult.body),
      );
    } else if (getNotificationSettingModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getNotificationSettingRepo(context: context);
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (getNotificationSettingModelResult.body != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${getNotificationSettingModelResult.body ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<DevicesDataResponseModel?> getDevicesDataRepo({
    required BuildContext context,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final getDevicesDataModelResult = await userAuthenticationApiProvider
        .getDevicesData(APIConstant.getDevicesDataAPIEP);

    String authToken = await SharedPreferenceService.getAuthToken;

    log("authToken : $authToken");
    log("getProfileDataModelResult body : ${getDevicesDataModelResult.body!}");
    log(
      "getProfileDataModelResult statusCode : ${getDevicesDataModelResult.statusCode}",
    );
    log(
      "getProfileDataModelResult request : ${getDevicesDataModelResult.request}",
    );

    if (getDevicesDataModelResult.statusCode != null &&
        getDevicesDataModelResult.statusCode == 200) {
      return devicesDataResponseModelFromJson(
        jsonEncode(getDevicesDataModelResult.body),
      );
    } else if (getDevicesDataModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getDevicesDataRepo(context: context);
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (getDevicesDataModelResult.body != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${getDevicesDataModelResult.body ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<InterestDataResponseModel?> getInterestsDataRepo({
    required BuildContext context,
  }) async
  {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final getInterestsDataModelResult = await userAuthenticationApiProvider
        .getInterestsData(APIConstant.getInterestsDataAPIEP);

    log(
      "getInterestsDataModelResult : ${jsonEncode(getInterestsDataModelResult.body!)}",
    );

    if (getInterestsDataModelResult.statusCode != null &&
        getInterestsDataModelResult.statusCode == 200) {
      return interestDataResponseModelFromJson(
        jsonEncode(getInterestsDataModelResult.body),
      );
    } else if (getInterestsDataModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getInterestsDataRepo(context: context);
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (getInterestsDataModelResult.body != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${getInterestsDataModelResult.body ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<MutualMatchesResponseModel?> getMutualMatchesDataRepo({
    required BuildContext context,
  }) async
  {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final getMutualMatchesDataModelResult = await userAuthenticationApiProvider
        .getMutualMatchesData(APIConstant.getMutualMatchesAPIEP);

    log(
      "getMutualMatchesDataModelResult : ${jsonEncode(getMutualMatchesDataModelResult.body!)}",
    );

    if (getMutualMatchesDataModelResult.statusCode != null &&
        getMutualMatchesDataModelResult.statusCode == 200) {
      return mutualMatchesResponseModelFromJson(
        jsonEncode(getMutualMatchesDataModelResult.body),
      );
    } else if (getMutualMatchesDataModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getMutualMatchesDataRepo(context: context);
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (getMutualMatchesDataModelResult.body != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${getMutualMatchesDataModelResult.body ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }
  @override
  Future<ConversationsListResponseModel?> getConversationsListDataRepo({
    required BuildContext context, required String cursor,
  required int limit,
  }) async
  {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    String url;
    if (cursor.isEmpty) {
      url = "${APIConstant.getChatConversationListAPIEP}?limit=$limit";
    } else {
      url = "${APIConstant.getChatConversationListAPIEP}?cursor=$cursor&limit=$limit";
    }

    log("📡 API URL: $url");
    final getConversationsListDataModelResult = await userAuthenticationApiProvider
        .getConversationsListData(url);

    log(
      "getConversationsListDataModelResult : ${jsonEncode(getConversationsListDataModelResult.body!)}",
    );

    if (getConversationsListDataModelResult.statusCode != null &&
        getConversationsListDataModelResult.statusCode == 200) {
      return conversationsListResponseModelFromJson(
        jsonEncode(getConversationsListDataModelResult.body),
      );
    } else if (getConversationsListDataModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getConversationsListDataRepo(context: context,limit: limit,cursor: cursor);
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (getConversationsListDataModelResult.body != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${getConversationsListDataModelResult.body ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }
  @override
  Future<ConversationsDetailResponseModel?> getConversationsDetailDataRepo({
    required BuildContext context,required String conversationId,
  }) async
  {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final getConversationsDetailDataModelResult = await userAuthenticationApiProvider
        .getConversationsDetailData("${APIConstant.getChatConversationListAPIEP}/$conversationId");

    log(
      "getConversationsDetailDataModelResult : ${jsonEncode(getConversationsDetailDataModelResult.body!)}",
    );

    if (getConversationsDetailDataModelResult.statusCode != null &&
        getConversationsDetailDataModelResult.statusCode == 200) {
      return conversationsDetailResponseModelFromJson(
        jsonEncode(getConversationsDetailDataModelResult.body),
      );
    } else if (getConversationsDetailDataModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getConversationsDetailDataRepo(context: context,conversationId: conversationId);
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (getConversationsDetailDataModelResult.body != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${getConversationsDetailDataModelResult.body ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<Conversation?> getUserConversation({
    required BuildContext context,required String conversationId,
  }) async
  {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final getConversationsDetailDataModelResult = await userAuthenticationApiProvider
        .getConversationsDetailData("${APIConstant.getChatConversationListAPIEP}/$conversationId");

    log(
      "getConversationsDetailDataModelResult : ${jsonEncode(getConversationsDetailDataModelResult.body!)}",
    );

    if (getConversationsDetailDataModelResult.statusCode != null &&
        getConversationsDetailDataModelResult.statusCode == 200) {
      return Conversation.fromJson(getConversationsDetailDataModelResult.body ?? {});
    } else if (getConversationsDetailDataModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getUserConversation(context: context,conversationId: conversationId);
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (getConversationsDetailDataModelResult.body != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${getConversationsDetailDataModelResult.body ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<MediaListResponseModel?> getMediaListDataRepo({
    required BuildContext context,required String conversationId,required String fileType,
  }) async
  {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final getMediaListDataModelResult = await userAuthenticationApiProvider
        .getMediaListData("${APIConstant.getChatConversationListAPIEP}/$conversationId/media?media_type=$fileType");

    log(
      "getMediaListDataModelResult $fileType: ${jsonEncode(getMediaListDataModelResult.body!)}",
    );

    if (getMediaListDataModelResult.statusCode != null &&
        getMediaListDataModelResult.statusCode == 200) {
      return mediaListResponseModelFromJson(
        jsonEncode(getMediaListDataModelResult.body),
      );
    } else if (getMediaListDataModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getMediaListDataRepo(context: context,conversationId: conversationId,fileType: fileType);
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (getMediaListDataModelResult.body != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${getMediaListDataModelResult.body ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }
  @override
  Future<MessagesListResponseModel?> getMessagesListDataRepo({
    required BuildContext context,
    required String conversationId,
    String? beforeMessageId,
    int? limit,
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    // Build query parameters
    String endpoint = "${APIConstant.getChatConversationListAPIEP}/$conversationId/messages";

    // Add query parameters
    List<String> queryParams = [];

    if (limit != null) {
      queryParams.add('limit=$limit');
    }

    if (beforeMessageId != null && beforeMessageId.isNotEmpty) {
      queryParams.add('before_message_id=$beforeMessageId');
      log("📄 Loading messages before: $beforeMessageId");
    } else {
      queryParams.add('skip=0');
      log("🆕 Loading initial messages");
    }

    // Append query parameters to endpoint
    if (queryParams.isNotEmpty) {
      endpoint += '?${queryParams.join('&')}';
    }

    log("📡 API Call: GET $endpoint");

    final getMessagesListDataModelResult = await userAuthenticationApiProvider
        .getMessagesListData(endpoint);

    log(
      "getMessagesListDataModelResult : ${jsonEncode(getMessagesListDataModelResult.body!)}",
    );

    if (getMessagesListDataModelResult.statusCode != null &&
        getMessagesListDataModelResult.statusCode == 200) {
      return messagesListResponseModelFromJson(
        jsonEncode(getMessagesListDataModelResult.body),
      );
    } else if (getMessagesListDataModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getMessagesListDataRepo(context: context,conversationId: conversationId);
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (getMessagesListDataModelResult.body != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${getMessagesListDataModelResult.body ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<ValuesDataResponseModel?> getValuesDataRepo({
    required BuildContext context,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final getValuesDataModelResult = await userAuthenticationApiProvider
        .getValuesData(APIConstant.getValuesDataAPIEP);
    log(
      "getValuesDataModelResult : ${jsonEncode(getValuesDataModelResult.body!)}",
    );

    if (getValuesDataModelResult.statusCode != null &&
        getValuesDataModelResult.statusCode == 200) {
      return valuesDataResponseModelFromJson(
        jsonEncode(getValuesDataModelResult.body),
      );
    } else if (getValuesDataModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getValuesDataRepo(context: context);
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (getValuesDataModelResult.body != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${getValuesDataModelResult.body ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<UserDataResponseModel?> getUserDataRepo({
    required BuildContext context,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final getUserDataModelResult = await userAuthenticationApiProvider
        .getUserData(APIConstant.getUserDataAPIEP);
    log("getUserDataModelResult : ${jsonEncode(getUserDataModelResult.body!)}");

    if (getUserDataModelResult.statusCode != null &&
        getUserDataModelResult.statusCode == 200) {
      return userDataResponseModelFromJson(
        jsonEncode(getUserDataModelResult.body),
      );
    } else if (getUserDataModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getUserDataRepo(context: context);
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (getUserDataModelResult.body != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${getUserDataModelResult.body ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }
  @override
  Future<GetCompareMatchListResponseModel?> getCompareMatchListRepo({
    required BuildContext context,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final getCompareMatchListModelResult = await userAuthenticationApiProvider
        .getCompareMatchList(APIConstant.getCompareMatchListAPIEP);
    log("getCompareMatchListModelResult : ${jsonEncode(getCompareMatchListModelResult.body!)}");

    if (getCompareMatchListModelResult.statusCode != null &&
        getCompareMatchListModelResult.statusCode == 200) {
      return getCompareMatchListResponseModelFromJson(
        jsonEncode(getCompareMatchListModelResult.body),
      );
    } else if (getCompareMatchListModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getCompareMatchListRepo(context: context);
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (getCompareMatchListModelResult.body != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${getCompareMatchListModelResult.body ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<Map<String, dynamic>?> deleteUserDataRepo({
    required BuildContext context,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final deleteUserDataModelResult = await userAuthenticationApiProvider
        .deleteUserData(APIConstant.getUserDataAPIEP);
    log(
      "getUserDataModelResult : ${jsonEncode(deleteUserDataModelResult.body!)}",
    );

    log(
      "getUserDataModelResult : ${jsonEncode(deleteUserDataModelResult.body!)}",
    );

    if (deleteUserDataModelResult.statusCode != null &&
        deleteUserDataModelResult.statusCode == 200) {
      return deleteUserDataModelResult.body!;
    } else if (deleteUserDataModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return deleteUserDataRepo(context: context);
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (deleteUserDataModelResult.body != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${deleteUserDataModelResult.body ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<MatchedUsersResponseModel?> getTopMatchedUsersDataRepo({
    required BuildContext context,
    required String paramString,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    String authToken = await SharedPreferenceService.getAuthToken;

    log("param string : ${APIConstant.topMatchUserDataAPIEP + paramString}");

    final matchedUsersResponseModelResult = await userAuthenticationApiProvider
        .getTopMatchData(APIConstant.topMatchUserDataAPIEP + paramString);

    log("authToken : $authToken");

    log(
      "matchedUsersResponseModelResult : ${jsonEncode(matchedUsersResponseModelResult.body!)}",
    );

    if (matchedUsersResponseModelResult.statusCode != null &&
        matchedUsersResponseModelResult.statusCode == 200) {
      return matchedUsersResponseModelFromJson(
        jsonEncode(matchedUsersResponseModelResult.body),
      );
    } else if (matchedUsersResponseModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getTopMatchedUsersDataRepo(
              context: context,
              paramString: paramString,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (matchedUsersResponseModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${matchedUsersResponseModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<MatchedUserModel?> getMatchedUserData({
    required BuildContext context,
    required String matchedUserId,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    String authToken = await SharedPreferenceService.getAuthToken;

    log("param string getMatchedUserData : ${APIConstant.matchUserId + matchedUserId}");

    final matchedUsersModelResult = await userAuthenticationApiProvider
        .getMatchedUserId(APIConstant.matchUserId + matchedUserId);

    log("authToken : $authToken");

    log(
      "matchedUsersResponseModelResult : ${jsonEncode(matchedUsersModelResult.body!)}",
    );

    if (matchedUsersModelResult.statusCode != null &&
        matchedUsersModelResult.statusCode == 200) {
      return matchedUserModelFromJson(
        jsonEncode(matchedUsersModelResult.body!["match"]),
      );
    } else if (matchedUsersModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getMatchedUserData(
              context: context,
              matchedUserId: matchedUserId,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (matchedUsersModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${matchedUsersModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<SwipeUserResponseModel?> postSwipeDataRepo({
    required BuildContext context,
    required Map<String, dynamic> postSwipeRequestModel,
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final swipeUserResponseModelResult = await userAuthenticationApiProvider
        .postSwipeData(APIConstant.kundliSwipeAPIEP, postSwipeRequestModel);

    log(
      "swipeUserResponseModelResult : ${jsonEncode(swipeUserResponseModelResult.body!)}",
    );

    if (swipeUserResponseModelResult.statusCode != null &&
        swipeUserResponseModelResult.statusCode == 200) {
      return swipeUserResponseModelFromJson(
        jsonEncode(swipeUserResponseModelResult.body),
      );
    } else if (swipeUserResponseModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return postSwipeDataRepo(
              context: context,
              postSwipeRequestModel: postSwipeRequestModel,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (swipeUserResponseModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${swipeUserResponseModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }
  // @override
  // Future<ProfileForVerifyResponseModel?> sendProfileForVerifyDataRepo({
  //   required BuildContext context,
  //   required FormData sendProfileForVerifyRequestModel,
  // })
  // async {
  //   final customColors = Theme.of(context).extension<MyCustomColors>()!;
  //   final sendProfileForVerifyResponseModelResult = await userAuthenticationApiProvider
  //       .sendProfileForVerifyData(APIConstant.sendProfileForVerifyAPIEP, sendProfileForVerifyRequestModel);
  //
  //   log(
  //     "sendProfileForVerifyResponseModelResult : ${jsonEncode(sendProfileForVerifyResponseModelResult.body!)}",
  //   );
  //
  //   if (sendProfileForVerifyResponseModelResult.statusCode != null &&
  //       sendProfileForVerifyResponseModelResult.statusCode == 200) {
  //     return profileForVerifyResponseModelFromJson(
  //       jsonEncode(sendProfileForVerifyResponseModelResult.body),
  //     );
  //   } else if (sendProfileForVerifyResponseModelResult.statusCode == 401) {
  //     if (context.mounted) {
  //       bool? refreshDone = await refreshTokenRepo(context: context);
  //       if (refreshDone == true) {
  //         if (context.mounted) {
  //           return sendProfileForVerifyDataRepo(
  //             context: context,
  //             sendProfileForVerifyRequestModel: sendProfileForVerifyRequestModel,
  //           );
  //         } else {
  //           return null;
  //         }
  //       } else {
  //         return null;
  //       }
  //     } else {
  //       return null;
  //     }
  //   } else {
  //     if (context.mounted) {
  //       if (sendProfileForVerifyResponseModelResult.body?["detail"] != null) {
  //         MethodConstants.showCustomToastNotification(
  //           message:
  //               "${sendProfileForVerifyResponseModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
  //           status: 1,
  //           title: AppConstants.invalidText.tr,
  //           toastColor: customColors.errorColor!,
  //           context: context,
  //         );
  //       } else {
  //         MethodConstants.showCustomToastNotification(
  //           title: AppConstants.invalidText.tr,
  //           message: AppConstants.somethingWentWrong.tr,
  //           status: 1,
  //           toastColor: customColors.errorColor!,
  //           context: context,
  //         );
  //       }
  //     }
  //     return null;
  //   }
  // }
  @override
  Future<ReportResponseModel?> reportsUserDataRepo({
    required BuildContext context,
    required  Map<String, dynamic> reportsUserRequestModel,bool? cotextPerfect=true
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final reportsUserResponseModelResult = await userAuthenticationApiProvider
        .reportsUserResponseData(APIConstant.reportsUserAPIEP, reportsUserRequestModel);

    log(
      "reportsUserResponseModelResult : ${jsonEncode(reportsUserResponseModelResult.body!)}",
    );

    if (reportsUserResponseModelResult.statusCode != null &&
        reportsUserResponseModelResult.statusCode == 201) {
      return reportResponseModelFromJson(
        jsonEncode(reportsUserResponseModelResult.body),
      );
    } else if (reportsUserResponseModelResult.statusCode == 401) {
      if (context.mounted && cotextPerfect!) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted && cotextPerfect) {
            return reportsUserDataRepo(
              context: context,
              reportsUserRequestModel: reportsUserRequestModel,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted && cotextPerfect!) {
        if (reportsUserResponseModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${reportsUserResponseModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<StartConversationResponseModel?> startConversationDataRepo({
    required BuildContext context,
    required Map<String, dynamic> postStartConversationRequestModel,
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final startConversationResponseModelResult = await userAuthenticationApiProvider
        .startConversationData(APIConstant.startChatConversationAPIEP, postStartConversationRequestModel);

    log(
      "startConversationResponseModelResult : ${jsonEncode(startConversationResponseModelResult.body!)}",
    );

    if (startConversationResponseModelResult.statusCode != null &&
        startConversationResponseModelResult.statusCode == 201) {

      return startConversationResponseModelFromJson(
        jsonEncode(startConversationResponseModelResult.body),
      );
    } else if (startConversationResponseModelResult.statusCode == 401) {

      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return startConversationDataRepo(
              context: context,
              postStartConversationRequestModel: postStartConversationRequestModel,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {

      if (context.mounted) {

        if (startConversationResponseModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${startConversationResponseModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {

          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<AgoraTokenResponseModel?> agoraTokenPostDataRepo({
    required BuildContext context,
    required Map<String, dynamic> agoraTokenPostDataRepoRequestModel,
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final agoraTokenPostResponseModelResult = await userAuthenticationApiProvider
        .agoraTokenPostData(APIConstant.agoraTokenPostAPIEP, agoraTokenPostDataRepoRequestModel);

    log(
      "agoraTokenPostResponseModelResult : ${jsonEncode(agoraTokenPostResponseModelResult.body!)}",
    );

    if (agoraTokenPostResponseModelResult.statusCode != null &&
        agoraTokenPostResponseModelResult.statusCode == 200) {

      return agoraTokenResponseModelFromJson(
        jsonEncode(agoraTokenPostResponseModelResult.body),
      );
    } else if (agoraTokenPostResponseModelResult.statusCode == 401) {

      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return agoraTokenPostDataRepo(
              context: context,
              agoraTokenPostDataRepoRequestModel: agoraTokenPostDataRepoRequestModel,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {

      if (context.mounted) {

        if (agoraTokenPostResponseModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${agoraTokenPostResponseModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {

          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }
  @override
  Future<PostContactReportResponseModel?> postContactReportRepo({
    required BuildContext context,
    required Map<String, dynamic> postContactReportRequestModel,
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final postContactReportResponseModelResult = await userAuthenticationApiProvider
        .postContactReport(APIConstant.postContactReportAPIEP, postContactReportRequestModel);

    log(
      "postContactReportResponseModelResult : ${jsonEncode(postContactReportResponseModelResult.body!)}",
    );

    if (postContactReportResponseModelResult.statusCode != null &&
        postContactReportResponseModelResult.statusCode == 201) {

      return postContactReportResponseModelFromJson(
        jsonEncode(postContactReportResponseModelResult.body),
      );
    } else if (postContactReportResponseModelResult.statusCode == 401) {

      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return postContactReportRepo(
              context: context,
              postContactReportRequestModel: postContactReportRequestModel,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {

      if (context.mounted) {

        if (postContactReportResponseModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${postContactReportResponseModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {

          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }
 @override
  Future<SaveCompareMatchResponseModel?> saveCompareMatchRepo({
    required BuildContext context,
    required Map<String, dynamic> saveCompareMatchRequestModel,
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final saveCompareMatchResponseModelResult = await userAuthenticationApiProvider
        .saveCompareMatch(APIConstant.saveCompareMatchAPIEP, saveCompareMatchRequestModel);

    log(
      "saveCompareMatchResponseModelResult : ${jsonEncode(saveCompareMatchResponseModelResult.body!)}",
    );

    if (saveCompareMatchResponseModelResult.statusCode != null &&
        saveCompareMatchResponseModelResult.statusCode == 200) {

      return saveCompareMatchResponseModelFromJson(
        jsonEncode(saveCompareMatchResponseModelResult.body),
      );
    } else if (saveCompareMatchResponseModelResult.statusCode == 401) {

      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return saveCompareMatchRepo(
              context: context,
              saveCompareMatchRequestModel: saveCompareMatchRequestModel,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {

      if (context.mounted) {

        if (saveCompareMatchResponseModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${saveCompareMatchResponseModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {

          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<SendNotificationResponseModel?> sendNotificationDataRepo({
    required BuildContext context,
    required Map<String, dynamic> sendNotificationDataRepoRepoRequestModel,
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final sendNotificationResponseModelResult = await userAuthenticationApiProvider
        .sendNotificationData(APIConstant.sendNotificationAPIEP, sendNotificationDataRepoRepoRequestModel);

    log(
      "sendNotificationResponseModelResult : ${jsonEncode(sendNotificationResponseModelResult.body!)}",
    );

    if (sendNotificationResponseModelResult.statusCode != null &&
        sendNotificationResponseModelResult.statusCode == 200) {

      return sendNotificationResponseModelFromJson(
        jsonEncode(sendNotificationResponseModelResult.body),
      );
    } else if (sendNotificationResponseModelResult.statusCode == 401) {

      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return sendNotificationDataRepo(
              context: context,
              sendNotificationDataRepoRepoRequestModel: sendNotificationDataRepoRepoRequestModel,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {

      if (context.mounted) {

        if (sendNotificationResponseModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${sendNotificationResponseModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {

          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }
  @override
  Future<SendNotificationResponseModel?> sendCallNotificationDataRepo({
    required BuildContext context,
    required Map<String, dynamic> sendCallNotificationDataRepoRepoRequestModel,
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final sendCallNotificationResponseModelResult = await userAuthenticationApiProvider
        .sendCallNotificationData(APIConstant.sendCallNotificationAPIEP, sendCallNotificationDataRepoRepoRequestModel);

    log(
      "sendNotificationResponseModelResult : ${jsonEncode(sendCallNotificationResponseModelResult.body!)}",
    );

    if (sendCallNotificationResponseModelResult.statusCode != null &&
        sendCallNotificationResponseModelResult.statusCode == 200) {

      return sendNotificationResponseModelFromJson(
        jsonEncode(sendCallNotificationResponseModelResult.body),
      );
    } else if (sendCallNotificationResponseModelResult.statusCode == 401) {

      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return sendCallNotificationDataRepo(
              context: context,
              sendCallNotificationDataRepoRepoRequestModel: sendCallNotificationDataRepoRepoRequestModel,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {

      if (context.mounted) {

        if (sendCallNotificationResponseModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${sendCallNotificationResponseModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {

          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<PartnerCompatibilityResponseModel?> cosmicCompatibilityCompareRepo({
    required BuildContext context,
    required Map<String, dynamic> cosmicCompatibilityCompareRequestModel,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final partnerCompatibilityResponseModelResult =
        await userAuthenticationApiProvider.cosmicCompatibilityCompare(
          APIConstant.generalCosmicCompatibilityCompare,
          cosmicCompatibilityCompareRequestModel,
        );

    log(
      "partnerCompatibilityResponseModelResult : ${jsonEncode(partnerCompatibilityResponseModelResult.body!)}",
    );

    if (partnerCompatibilityResponseModelResult.statusCode != null &&
        partnerCompatibilityResponseModelResult.statusCode == 200) {
      return partnerCompatibilityResponseModelFromJson(
        jsonEncode(partnerCompatibilityResponseModelResult.body),
      );
    } else if (partnerCompatibilityResponseModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return cosmicCompatibilityCompareRepo(
              context: context,
              cosmicCompatibilityCompareRequestModel:
                  cosmicCompatibilityCompareRequestModel,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (partnerCompatibilityResponseModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${partnerCompatibilityResponseModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<DeductUserRewardsPointsModel?> deductUserRewardsPointsRepo({
    required BuildContext context,
    required Map<String, dynamic> deductUserRewardsPointsRepoRequestModel,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final deductUserRewardsPointsModelResult =
        await userAuthenticationApiProvider.deductUserRewardsPoints(
          APIConstant.deductRewardPointsAPIEP,
          deductUserRewardsPointsRepoRequestModel,
        );

    log(
      "deductUserRewardsPointsModelResult : ${jsonEncode(deductUserRewardsPointsModelResult.body!)}",
    );

    if (deductUserRewardsPointsModelResult.statusCode != null &&
        deductUserRewardsPointsModelResult.statusCode == 200) {
      return deductUserRewardsPointsModelFromJson(
        jsonEncode(deductUserRewardsPointsModelResult.body),
      );
    } else if (deductUserRewardsPointsModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return deductUserRewardsPointsRepo(
              context: context,
              deductUserRewardsPointsRepoRequestModel:
              deductUserRewardsPointsRepoRequestModel,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (deductUserRewardsPointsModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${deductUserRewardsPointsModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<GetYouLikeModel?> getYouLikeListResponseModelRepo({
    required BuildContext context,
    required String page,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final getYouLikeModelResult = await userAuthenticationApiProvider
        .getYouLikeListResponseModel(
          "${APIConstant.kundliYouLikeAPIEP}${page.isNotEmpty?"?cursor=$page":""}",
        );

    log("getYouLikeModelResult : ${jsonEncode(getYouLikeModelResult.body!)}");

    if (getYouLikeModelResult.statusCode != null &&
        getYouLikeModelResult.statusCode == 200) {
      return getYouLikeModelFromJson(jsonEncode(getYouLikeModelResult.body));
    } else if (getYouLikeModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getYouLikeListResponseModelRepo(
              context: context,
              page: page,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (getYouLikeModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${getYouLikeModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<GetYouLikeModel?> getLikesYouListResponseModelRepo({
    required BuildContext context,
    required String page,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final getLikesYouModelResult = await userAuthenticationApiProvider
        .getLikesYouListResponseModel(
          "${APIConstant.kundliLikesYouAPIEP}${page.isNotEmpty?"?cursor=$page":""}",
        );

    log("getLikesYouModelResult : ${jsonEncode(getLikesYouModelResult.body!)}");

    if (getLikesYouModelResult.statusCode != null &&
        getLikesYouModelResult.statusCode == 200) {
      return getYouLikeModelFromJson(jsonEncode(getLikesYouModelResult.body));
    } else if (getLikesYouModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getLikesYouListResponseModelRepo(
              context: context,
              page: page,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (getLikesYouModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${getLikesYouModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<DailyCosmicTipModel?> getDailyCosmicTipRepo({
    required BuildContext context,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final dailyCosmicTipModelResult = await userAuthenticationApiProvider
        .getDailyCosmicTip(APIConstant.dailyCosmicInsightsAPIEP);

    log(
      "dailyCosmicTipModelResult : ${jsonEncode(dailyCosmicTipModelResult.body!)}",
    );

    if (dailyCosmicTipModelResult.statusCode != null &&
        dailyCosmicTipModelResult.statusCode == 200) {
      return dailyCosmicTipModelFromJson(
        jsonEncode(dailyCosmicTipModelResult.body),
      );
    } else if (dailyCosmicTipModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getDailyCosmicTipRepo(context: context);
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (dailyCosmicTipModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${dailyCosmicTipModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<SearchUsersResponseModel?> getSearchUsersRepo({
    required BuildContext context,
    required String paramString,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final searchUsersResponseModelResult = await userAuthenticationApiProvider
        .getSearchUsers(APIConstant.searchAPIEP + paramString);

    log(
      "searchUsersResponseModelResult : ${jsonEncode(searchUsersResponseModelResult.body!)}",
    );

    if (searchUsersResponseModelResult.statusCode != null &&
        searchUsersResponseModelResult.statusCode == 200) {
      return searchUsersResponseModelFromJson(
        jsonEncode(searchUsersResponseModelResult.body),
      );
    } else if (searchUsersResponseModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getSearchUsersRepo(
              context: context,
              paramString: paramString,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (searchUsersResponseModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${searchUsersResponseModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }

  @override
  Future<AdmitRewardPointsModel?> admitRewardsPointsRepo({
    required BuildContext context
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final admitRewardPointsModelResult = await userAuthenticationApiProvider
        .admitRewardsPoints(APIConstant.admitRewardPointsAPIEP);

    log(
      "admitRewardPointsModelResult : ${jsonEncode(admitRewardPointsModelResult.body!)}",
    );

    if (admitRewardPointsModelResult.statusCode != null &&
        admitRewardPointsModelResult.statusCode == 200) {
      return admitRewardPointsModelFromJson(
        jsonEncode(admitRewardPointsModelResult.body),
      );
    } else if (admitRewardPointsModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return admitRewardsPointsRepo(
              context: context,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (admitRewardPointsModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
                "${admitRewardPointsModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }


  @override
  Future<Map<String, dynamic>?> muteConversationCallRepo({
    required BuildContext context,
    required Map<String, dynamic> muteConversationCallRequestModel,required String conversationId
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final muteConversationModelResult = await userAuthenticationApiProvider
        .muteConversationCall(
      "${APIConstant.getChatConversationListAPIEP}/$conversationId/mute",
      muteConversationCallRequestModel,
    );

    if (muteConversationModelResult.statusCode != null &&
        muteConversationModelResult.statusCode == 200) {
      return muteConversationModelResult.body;
    } else if (muteConversationModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return muteConversationCallRepo(
              context: context,
            conversationId: conversationId,muteConversationCallRequestModel: muteConversationCallRequestModel
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    }else {
      if (context.mounted) {
        if (muteConversationModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
            "${muteConversationModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }


  @override
  Future<Map<String, dynamic>?> unMuteConversationCallRepo({
    required BuildContext context,
    required String conversationId
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final unMuteConversationModelResult = await userAuthenticationApiProvider
        .unMuteConversationCall(
      "${APIConstant.getChatConversationListAPIEP}/$conversationId/unmute",
      {},
    );

    if (unMuteConversationModelResult.statusCode != null &&
        unMuteConversationModelResult.statusCode == 200) {
      return unMuteConversationModelResult.body;
    } else if (unMuteConversationModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return unMuteConversationCallRepo(
              context: context,
            conversationId: conversationId
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    }else {
      if (context.mounted) {
        if (unMuteConversationModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
            "${unMuteConversationModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }
  @override
  Future<Map<String, dynamic>?> disappearingMessagesCallRepo({
    required BuildContext context,
    required Map<String, dynamic> muteConversationCallRequestModel,required String conversationId
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final disappearingMessagesModelResult = await userAuthenticationApiProvider
        .disappearingMessagesCall(
      "${APIConstant.getChatConversationListAPIEP}/$conversationId/disappearing-messages",
      muteConversationCallRequestModel,
    );

    if (disappearingMessagesModelResult.statusCode != null &&
        disappearingMessagesModelResult.statusCode == 200) {
      return disappearingMessagesModelResult.body;
    } else if (disappearingMessagesModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return disappearingMessagesCallRepo(
              context: context,
            conversationId: conversationId,muteConversationCallRequestModel: muteConversationCallRequestModel
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    }else {
      if (context.mounted) {
        if (disappearingMessagesModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
            "${disappearingMessagesModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }
  @override
  Future<Map<String, dynamic>?> pinConversationCallRepo({
    required BuildContext context,
    required String conversationId
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final pinConversationModelResult = await userAuthenticationApiProvider
        .pinConversationCall(
      "${APIConstant.getChatConversationListAPIEP}/$conversationId/pin",
      {},
    );

    if (pinConversationModelResult.statusCode != null &&
        pinConversationModelResult.statusCode == 200) {
      return pinConversationModelResult.body;
    }else if (pinConversationModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return pinConversationCallRepo(
              context: context,
             conversationId: conversationId
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (pinConversationModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
            "${pinConversationModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }
  @override
  Future<Map<String, dynamic>?> clearConversationCallRepo({
    required BuildContext context,
    required String conversationId
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final clearConversationModelResult = await userAuthenticationApiProvider
        .clearConversationCall(
      "${APIConstant.getChatConversationListAPIEP}/$conversationId/clear",
      {},
    );

    if (clearConversationModelResult.statusCode != null &&
        clearConversationModelResult.statusCode == 200) {
      return clearConversationModelResult.body;
    } else if (clearConversationModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return clearConversationCallRepo(
              context: context,
              conversationId: conversationId
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    }else {
      if (context.mounted) {
        if (clearConversationModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
            "${clearConversationModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }
  @override
  Future<Map<String, dynamic>?> unPinConversationCallRepo({
    required BuildContext context,
    required String conversationId
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final unPinConversationModelResult = await userAuthenticationApiProvider
        .unPinConversationCall(
      "${APIConstant.getChatConversationListAPIEP}/$conversationId/unpin",
      {},
    );

    if (unPinConversationModelResult.statusCode != null &&
        unPinConversationModelResult.statusCode == 200) {
      return unPinConversationModelResult.body;
    }else if (unPinConversationModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return unPinConversationCallRepo(
              context: context,
              conversationId: conversationId
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (unPinConversationModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
            "${unPinConversationModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }  @override
  Future<Map<String, dynamic>?> addFavoritesConversationCallRepo({
    required BuildContext context,
   required String conversationId
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final addFavoritesConversationModelResult = await userAuthenticationApiProvider
        .addFavoritesConversationCall(
      "${APIConstant.getChatConversationListAPIEP}/$conversationId/add-to-favorites",
     {},
    );

    if (addFavoritesConversationModelResult.statusCode != null &&
        addFavoritesConversationModelResult.statusCode == 200) {
      return addFavoritesConversationModelResult.body;
    }else if (addFavoritesConversationModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return addFavoritesConversationCallRepo(
              context: context,
             conversationId: conversationId
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    } else {
      if (context.mounted) {
        if (addFavoritesConversationModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
            "${addFavoritesConversationModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }
  @override
  Future<Map<String, dynamic>?> removeFavoritesConversationCallRepo({
    required BuildContext context,
    required String conversationId
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final removeFavoritesConversationModelResult = await userAuthenticationApiProvider
        .removeFavoritesConversationCall(
      "${APIConstant.getChatConversationListAPIEP}/$conversationId/remove-from-favorites",
    {},
    );

    if (removeFavoritesConversationModelResult.statusCode != null &&
        removeFavoritesConversationModelResult.statusCode == 200) {
      return removeFavoritesConversationModelResult.body;
    } else if (removeFavoritesConversationModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return removeFavoritesConversationCallRepo(
              context: context,
            conversationId: conversationId
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    }else {
      if (context.mounted) {
        if (removeFavoritesConversationModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
            "${removeFavoritesConversationModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }
 @override
  Future<Map<String, dynamic>?> unMatchConversationCallRepo({
    required BuildContext context,
    required String conversationId
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final unMatchConversationModelResult = await userAuthenticationApiProvider
        .unMatchConversationCall(
      "${APIConstant.getChatConversationListAPIEP}/$conversationId/unmatch",
    {},
    );

    if (unMatchConversationModelResult.statusCode != null &&
        unMatchConversationModelResult.statusCode == 200) {
      return unMatchConversationModelResult.body;
    } else if (unMatchConversationModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return unMatchConversationCallRepo(
              context: context,
              conversationId: conversationId
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    }else {
      if (context.mounted) {
        if (unMatchConversationModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
            "${unMatchConversationModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }
  @override
  Future<Map<String, dynamic>?> unBlockUserCallRepo({
    required BuildContext context,
    required String userId
  })
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final unBlockUserModelResult = await userAuthenticationApiProvider
        .unBlockUserModelCall(
      "${APIConstant.unblockUserAPIEP}/$userId/unblock",
    {},
    );

    if (unBlockUserModelResult.statusCode != null &&
        unBlockUserModelResult.statusCode == 200) {

      return unBlockUserModelResult.body;
    } else if (unBlockUserModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return unBlockUserCallRepo(
              context: context,
              userId: userId
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    }else {  log("1111 ${APIConstant.unblockUserAPIEP}/$userId/unblock    ${unBlockUserModelResult.statusCode.toString()}");
      if (context.mounted) {
        if (unBlockUserModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
            "${unBlockUserModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }
  @override
  Future<GetNotificationResponseModel?> getNotificationsCallRepo({
    required BuildContext context, required String cursor,
    required int limit,})
  async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    String url;
    if (cursor.isEmpty) {
      url = "${APIConstant.getNotificationsAPIEP}?limit=$limit&include_read=true&include_deleted=false";
    } else {
      url = "${APIConstant.getNotificationsAPIEP}?cursor=$cursor&limit=$limit&include_read=true&include_deleted=false";
    }
    final getNotificationModelResult = await userAuthenticationApiProvider
        .getNotificationCall(
      url,
      {},
    );

    if (getNotificationModelResult.statusCode != null &&
        getNotificationModelResult.statusCode == 200) {
      return
      getNotificationResponseModelFromJson(
        jsonEncode(getNotificationModelResult.body),
      );
    } else if (getNotificationModelResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return getNotificationsCallRepo(
                context: context,cursor: cursor,limit: limit
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    }else {
      if (context.mounted) {
        if (getNotificationModelResult.body?["detail"] != null) {
          MethodConstants.showCustomToastNotification(
            message:
            "${getNotificationModelResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr}",
            status: 1,
            title: AppConstants.invalidText.tr,
            toastColor: customColors.errorColor!,
            context: context,
          );
        } else {
          MethodConstants.showCustomToastNotification(
            title: AppConstants.invalidText.tr,
            message: AppConstants.somethingWentWrong.tr,
            status: 1,
            toastColor: customColors.errorColor!,
            context: context,
          );
        }
      }
      return null;
    }
  }
}
