import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/firebase_google_token_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import '../../../../infrastructure/commons/constants/app_constants.dart';

class LoginController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  LoginController({required this.authenticationAPIRepository});

  static LoginController get to => Get.isRegistered<LoginController>()
      ? Get.find<LoginController>()
      : Get.put(LoginController(authenticationAPIRepository: Get.find()));

  Rx<TextEditingController> emailController = TextEditingController().obs;
  Rx<TextEditingController> passwordController = TextEditingController().obs;

  Rx<FocusNode> emailFocusNode = FocusNode().obs;
  Rx<FocusNode> passwordFocusNode = FocusNode().obs;

  RxBool showPassword = false.obs;

  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  Rx<AutovalidateMode> loginFormAutoValidateMode =
      AutovalidateMode.disabled.obs;

  LoginResponseModel? loginResponseModel;
  Rx<LoginResponseModel> afterAPICallLoginResponseModel =
      LoginResponseModel().obs;
  FirebaseGoogleResponseModel? firebaseGoogleResponseModel;
  Rx<FirebaseGoogleResponseModel> afterAPICallFirebaseGoogleResponseModel =
      FirebaseGoogleResponseModel().obs;

  RxBool apiCallLoader = false.obs;
  RxBool firebaseTokenLoader = false.obs;
  RxBool firebaseTokenAppleLoader = false.obs;

  final GeolocatorPlatform geolocatorPlatform = GeolocatorPlatform.instance;
  Map<String, dynamic>? currentLocationModel;

  @override
  void onInit() {
    emailFocusNode.value.addListener(() {
      log("emailFocusNode changed: ${emailFocusNode.value.hasFocus}");
      update();
    });
    passwordFocusNode.value.addListener(() {
      log("passwordFocusNode changed: ${passwordFocusNode.value.hasFocus}");
      update();
    });
    update();
    super.onInit();
  }

  final GoogleSignIn googleSignIn = GoogleSignIn(
    serverClientId: dotenv.get('GOOGLE_SERVER_CLIENT_ID'),
  );
  Future<String?> getSafeFCMToken() async {
    try {
      log("🔄 Attempting to get FCM token...");

      // Check if Firebase is initialized
      final token = await FirebaseMessaging.instance.getToken().timeout(
        Duration(seconds: 10),
        onTimeout: () {
          log("⏱️ FCM token fetch timeout");
          return null;
        },
      );

      if (token != null) {
        log("✅ FCM Token: $token");
        return token;
      } else {
        log("⚠️ FCM Token is null");
        return null;
      }
    } catch (e) {
      log("❌ FCM Token Error: $e");

      // Check specific error types
      if (e.toString().contains('SERVICE_NOT_AVAILABLE')) {
        log("❌ Google Play Services not available");
      } else if (e.toString().contains('NETWORK_ERROR')) {
        log("❌ Network error while fetching token");
      }

      return null;
    }
  }
  callGoogleLogin({required BuildContext context}) async {
    firebaseTokenLoader.value = true;
    update();
    final FirebaseAuth auth = FirebaseAuth.instance;
    try {
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        firebaseTokenLoader.value = false;
        update();
        return;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      await auth.signInWithCredential(credential);
      final user = auth.currentUser;
      final idToken = await user?.getIdToken(true);

      if (context.mounted) {
        googleLoginByFirebaseToken(
          context: context,
          deviceLocation: AppConstants.location,
          idToken: idToken ?? '',
        );
        firebaseTokenLoader.value = false;
        update();
      }
    } catch (error) {
      log("Google Sign-In Error: $error");
      firebaseTokenLoader.value = false;
      update();
    }
  }

  Future<Map<String, dynamic>> getDeviceInfoWithToken() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    String? fcmToken = await getSafeFCMToken();
    // String? fcmToken = await FirebaseMessaging.instance.getToken();

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      return {
        "device_id": androidInfo.id,
        "device_type": "android",
        "device_name": androidInfo.name,
        "fcm_token": fcmToken ??'',
      };
    } else {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      return {
        "device_id": iosInfo.identifierForVendor ?? "unknown",
        "device_type": "ios",
        "device_name": iosInfo.name,
        "fcm_token": fcmToken ??'',
      };
    }
  }

  callAppleLogin({required BuildContext context}) async {
    firebaseTokenAppleLoader.value = true;
    update();

    try {
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      final OAuthProvider oAuthProvider = OAuthProvider('apple.com');
      final AuthCredential credential = oAuthProvider.credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
      );

      final userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );
      final idToken = await userCredential.user?.getIdToken(true);

      log("Apple Login Success - Firebase ID Token: $idToken");

      if (context.mounted && idToken != null) {
        await googleLoginByFirebaseToken(
          context: context,
          idToken: idToken,
          deviceLocation: AppConstants.location,
        );
      }
    } catch (error) {
      log("Apple Sign-In Error: $error");
    } finally {
      firebaseTokenAppleLoader.value = false;
      update();
    }
  }

  // callAppleLogin({required BuildContext context}) async {
  //   apiCallLoader.value = true;
  //   update();
  //
  //   try {
  //     final credential = await SignInWithApple.getAppleIDCredential(
  //       scopes: [
  //         AppleIDAuthorizationScopes.email,
  //         AppleIDAuthorizationScopes.fullName,
  //       ],
  //     );
  //
  //     log("Apple ID Token: ${credential.identityToken}");
  //     log("Apple User Identifier: ${credential.userIdentifier}");
  //
  //     DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
  //     String? fcmToken = await FirebaseMessaging.instance.getToken();
  //
  //     Map<String, dynamic> loginRequestModel = {
  //       "access_token": credential.identityToken,
  //       "provider": "apple",
  //       "device_info": {},
  //       "current_location": await MethodConstants.handleLocationData(),
  //     };
  //
  //     if (Platform.isAndroid) {
  //       AndroidDeviceInfo androidDeviceInfo = await deviceInfo.androidInfo;
  //       loginRequestModel["device_info"] = {
  //         "device_id": androidDeviceInfo.id,
  //         "device_type": "android",
  //         "device_name": androidDeviceInfo.name,
  //         "fcm_token": fcmToken,
  //       };
  //     } else {
  //       IosDeviceInfo iosDeviceInfo = await deviceInfo.iosInfo;
  //       loginRequestModel["device_info"] = {
  //         "device_id": iosDeviceInfo.identifierForVendor,
  //         "device_type": "ios",
  //         "device_name": iosDeviceInfo.name,
  //         "fcm_token": fcmToken,
  //       };
  //     }
  //
  //     // if (context.mounted) {
  //     //   callSocialLoginMainAPI(
  //     //     context: context,
  //     //     loginRequestModel: loginRequestModel,
  //     //     isGoogle: false,
  //     //   );
  //     // }
  //   } catch (error) {
  //     log("Apple Sign-In Error: $error");
  //     apiCallLoader.value = false;
  //     update();
  //   }
  // }

  // callSocialLoginMainAPI({
  //   required BuildContext context,
  //   required Map<String, dynamic> loginRequestModel,
  //   required bool isGoogle,
  // }) async
  // {
  //   final customColors = Theme.of(context).extension<MyCustomColors>()!;
  //
  //   loginResponseModel = isGoogle
  //       ? await authenticationAPIRepository.postGoogleLoginRepo(
  //           context: context,
  //           loginRequestModel: loginRequestModel,
  //         )
  //       : await authenticationAPIRepository.postAppleLoginRepo(
  //           context: context,
  //           loginRequestModel: loginRequestModel,
  //         );
  //
  //   if (loginResponseModel != null) {
  //     afterAPICallLoginResponseModel.value = loginResponseModel!;
  //
  //     if (afterAPICallLoginResponseModel.value.user != null) {
  //       if (context.mounted) {
  //         MethodConstants.showCustomToastNotification(
  //           message: AppConstants.loginSuccessText.tr,
  //           status: 0,
  //           title: AppConstants.successText.tr,
  //           toastColor: customColors.successColor!,
  //           context: context,
  //         );
  //       }
  //
  //       await SharedPreferenceService.saveUserDetail(
  //         userDataModelToJson(afterAPICallLoginResponseModel.value.user!),
  //       );
  //       await SharedPreferenceService.saveLoggedIn(true);
  //       await SharedPreferenceService.saveRefreshToken(
  //         afterAPICallLoginResponseModel.value.refreshToken ?? "",
  //       );
  //       await SharedPreferenceService.saveAuthToken(
  //         afterAPICallLoginResponseModel.value.accessToken ?? "",
  //       );
  //       if (!(afterAPICallLoginResponseModel.value.user!.profileCompleted!)) {
  //         Get.toNamed(RoutesConstants.profileSetupMainScreen);
  //       } else {
  //         Get.offAllNamed(RoutesConstants.homeNavigationScreen);
  //       }
  //     }
  //     apiCallLoader.value = false;
  //     update();
  //   } else {
  //     apiCallLoader.value = false;
  //     update();
  //   }
  // }

  callLoginAPI({required BuildContext context}) async {
    apiCallLoader.value = true;
    update();
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    // String? fcmToken = await FirebaseMessaging.instance.getToken();
    String? fcmToken = await getSafeFCMToken();
    log("fcmToken : $fcmToken");
    Map<String, dynamic> loginRequestModel;
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidDeviceInfo = await deviceInfo.androidInfo;

      loginRequestModel = {
        "email": emailController.value.text,
        "password": passwordController.value.text,
        "device_info": {
          "device_id": androidDeviceInfo.id,
          "device_type": "android",
          "device_name": androidDeviceInfo.name,
          "fcm_token": fcmToken ?? '',
        },
        "current_location": await MethodConstants.handleLocationData(),
      };

      log("login object : ${jsonEncode(loginRequestModel)}");

      if (context.mounted) {
        callLoginMainAPI(
          context: context,
          loginRequestModel: loginRequestModel,
        );
      }
    } else {
      IosDeviceInfo iosDeviceInfo = await deviceInfo.iosInfo;

 loginRequestModel = {
        "email": emailController.value.text,
        "password": passwordController.value.text,
        "device_info": {
          "device_id": iosDeviceInfo.identifierForVendor,
          "device_type": "ios",
          "device_name": iosDeviceInfo.name,
          "fcm_token": fcmToken,
        },
        "current_location": currentLocationModel,
      };

      log("login object : ${jsonEncode(loginRequestModel)}");

      if (context.mounted) {
        callLoginMainAPI(
          context: context,
          loginRequestModel: loginRequestModel,
        );
      }
    }
  }

  googleLoginByFirebaseToken({
    required BuildContext context,
    required String idToken,
    required String deviceLocation,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    firebaseTokenLoader.value = true;
    update();
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    String? fcmToken = await getSafeFCMToken();
    // String? fcmToken = await FirebaseMessaging.instance.getToken();

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidDeviceInfo = await deviceInfo.androidInfo;
      if (context.mounted) {
        firebaseGoogleResponseModel = await authenticationAPIRepository
            .postFirebaseTokenForLogInRepo(
              context: context,
              postFirebaseTokenRequestModel: {
                "device_info": {
                  "device_id": androidDeviceInfo.id,
                  "device_location": deviceLocation,
                  "device_name": androidDeviceInfo.name,
                  "device_type": "android",
                  "fcm_token": fcmToken ?? '',
                },
                "id_token": idToken,
              },
            );
      }
    } else {
      IosDeviceInfo iosDeviceInfo = await deviceInfo.iosInfo;
      if (context.mounted) {
        firebaseGoogleResponseModel = await authenticationAPIRepository
            .postFirebaseTokenForLogInRepo(
              context: context,
              postFirebaseTokenRequestModel: {
                "device_info": {
                  "device_id": iosDeviceInfo.identifierForVendor,
                  "device_location": deviceLocation,
                  "device_name": iosDeviceInfo.name,
                  "device_type": "ios",
                  "fcm_token": fcmToken ?? '',
                },
                "id_token": idToken,
              },
            );
      }
    }

    if (firebaseGoogleResponseModel != null) {
      afterAPICallFirebaseGoogleResponseModel.value =
          firebaseGoogleResponseModel!;
      log(
        "authToken : ${afterAPICallFirebaseGoogleResponseModel.value.accessToken}",
      );
      if (afterAPICallFirebaseGoogleResponseModel.value.user != null) {
        if (context.mounted) {
          MethodConstants.showCustomToastNotification(
            message: AppConstants.loginSuccessText.tr,
            status: 0,
            title: AppConstants.successText.tr,
            toastColor: customColors.successColor!,
            context: context,
          );
        }

        await SharedPreferenceService.saveUserDetail(
          userDataModelToJson(
            afterAPICallFirebaseGoogleResponseModel.value.user!,
          ),
        );
        await SharedPreferenceService.saveLoggedIn(true);
        await SharedPreferenceService.saveRefreshToken(
          afterAPICallFirebaseGoogleResponseModel.value.refreshToken!,
        );
        await SharedPreferenceService.saveAuthToken(
          afterAPICallFirebaseGoogleResponseModel.value.accessToken!,
        );
        if (!(afterAPICallFirebaseGoogleResponseModel
            .value
            .user!
            .profileCompleted!)) {
          Get.toNamed(RoutesConstants.profileSetupMainScreen);
        } else {
          Get.offAllNamed(RoutesConstants.homeNavigationScreen);
        }
      }
      firebaseTokenLoader.value = false;
      update();
    } else {
      firebaseTokenLoader.value = false;
      update();
    }
  }

  callLoginMainAPI({
    required BuildContext context,
    required Map<String, dynamic> loginRequestModel,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    loginResponseModel = await authenticationAPIRepository
        .postAuthenticationUserRepo(
          context: context,
          loginRequestModel: loginRequestModel,
        );

    if (loginResponseModel != null) {
      afterAPICallLoginResponseModel.value = loginResponseModel!;

      log("authToken : ${afterAPICallLoginResponseModel.value.accessToken}");
      if (afterAPICallLoginResponseModel.value.user != null) {
        if (context.mounted) {
          MethodConstants.showCustomToastNotification(
            message: AppConstants.loginSuccessText.tr,
            status: 0,
            title: AppConstants.successText.tr,
            toastColor: customColors.successColor!,
            context: context,
          );
        }

        await SharedPreferenceService.saveUserDetail(
          userDataModelToJson(afterAPICallLoginResponseModel.value.user!),
        );
        await SharedPreferenceService.saveLoggedIn(true);
        await SharedPreferenceService.saveRefreshToken(
          afterAPICallLoginResponseModel.value.refreshToken!,
        );
        await SharedPreferenceService.saveAuthToken(
          afterAPICallLoginResponseModel.value.accessToken!,
        );
        if (!(afterAPICallLoginResponseModel.value.user!.profileCompleted!)) {
          Get.toNamed(RoutesConstants.profileSetupMainScreen);
        } else {
          Get.offAllNamed(RoutesConstants.homeNavigationScreen);
        }
      }
      apiCallLoader.value = false;
      update();
    } else {
      apiCallLoader.value = false;
      update();
    }
  }
}
