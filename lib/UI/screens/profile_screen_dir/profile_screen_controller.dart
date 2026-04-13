import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/profile_for_verify_response_model.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/custome_response/profil_data_model.dart';
import 'package:neho_app/infrastructure/models/responses/profile_data_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';
import 'custom_widgets/selfie_camera_screen.dart';
import 'custom_widgets/selfie_controller.dart';

class ProfileScreenController extends GetxController
    with GetTickerProviderStateMixin {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  ProfileScreenController({required this.authenticationAPIRepository});

  final ScrollController planScroll = ScrollController();
  final RxInt currentPlanIndex = 0.obs;

  RxInt selectedIndex = 0.obs;
  RxBool astroBg = false.obs;
  RxBool profileLoader = false.obs;
  RxBool monthlyToggle = false.obs;

  // NEW
  bool isUserScrolling = false;

  @override
  void onInit() {
    getProfileDataAPI(context: Get.context!);

    update();
    planScroll.addListener(_scrollListener);
    super.onInit();
  }

  XFile? profileCapture;
  final ImagePicker picker = ImagePicker();

  Future<void> pickProfile({required BuildContext context}) async {
    try {
      final XFile? file = await Get.to(() => const SelfieCameraScreen());
      if (file != null) {
        profileCapture = file;
        if(context.mounted) {
          SelfieController? selfieController;
          if (Get.isRegistered<SelfieController>()) {
            selfieController = Get.find<SelfieController>();
          }
          await sendProfilePhotoForVerify(context: context,profileImage: file,onProgress: (progress, message) {
            // Yeh callback SelfieController ke UI ko update karega
            selfieController?.uploadProgress.value = progress;
            // selfieController?.progressStatusMessage.value = message;
          },
    onComplete: () {
    // Jab kaam khatam ho jaye
    selfieController?.isUploading.value = false;
    },);
          log("1111111 ${profileCapture.toString()}");
        }
      }
    } catch (e) {
      log("❌ Camera error: $e");
      Get.snackbar('Error', 'Failed to access camera: $e');
    }
  }


  late Stream<VerificationEvent> verificationStream;



  RxBool sendProfilePhotoLoader = false.obs;
  RxDouble currentProgress = 0.0.obs;
  RxString progressMessage = "".obs;


  // ProfileScreenController.dart - FIXED with proper file handling

  Future<void> sendProfilePhotoForVerify({
    required BuildContext context,
    required XFile profileImage,
    required Function(double, String) onProgress,
    required VoidCallback onComplete,
  }) async {
    String authToken = await SharedPreferenceService.getAuthToken;

    try {
      sendProfilePhotoLoader.value = true;
      currentProgress.value = 0.0;
      progressMessage.value = "Starting verification...";
      update();


      final fileBytes = await profileImage.readAsBytes();
      final fileName = profileImage.path.split('/').last;
      final extension = fileName.split('.').last.toLowerCase();

      log("📂 File: $fileName");
      log("📏 Size: ${fileBytes.length} bytes");
      log("🎨 Extension: $extension");
      log("🔑 Token: ${authToken.substring(0, 30)}...");

      var request = http.MultipartRequest(
        'POST',
        Uri.parse('https://api.nehodating.com/api/v1/face-verification/verify'),
      );


      request.headers.addAll({
        'Authorization': "Bearer $authToken",
        'Accept': 'text/event-stream',

      });


      final multipartFile = http.MultipartFile.fromBytes(
        'face_image',
        fileBytes,
        filename: fileName,
        contentType: MediaType('image', extension),
      );

      request.files.add(multipartFile);

      log("📤 Sending request to server...");
      log("🔗 URL: ${request.url}");
      log("📋 Headers: ${request.headers}");
      log("📎 Files: ${request.files.length}");

      final response = await request.send();
      log("📡 Response status: ${response.statusCode}");
      log("📡 Response headers: ${response.headers}");


      if (response.statusCode != 200) {

        final errorBody = await response.stream.bytesToString();
        log("❌ Error body: $errorBody");
        throw Exception("Server returned ${response.statusCode}: $errorBody");
      }

      bool isCompleted = false;

      response.stream
          .transform(utf8.decoder)
          .transform(const LineSplitter())
          .listen(
            (String line) {
          log("📥 Received: $line");

          if (line.trim().isEmpty) return;

          try {
            if (line.startsWith('data: ')) {
              final jsonStr = line.substring(6).trim();
              if (jsonStr.isEmpty) return;

              final data = jsonDecode(jsonStr);

              if (data['progress'] != null) {
                double progress = (data['progress'] as num).toDouble();
                String message = data['message'] ?? "Processing...";

                log("📊 Progress: $progress% - $message");

                currentProgress.value = progress;
                progressMessage.value = message;
                onProgress(progress, message);

              }

              if (data['status'] == 'success' && data['result'] != null) {
                isCompleted = true;

                  Get.offNamed(RoutesConstants.profileVerifySuccessScreen);


              }else if(data['status'] == 'failed' || data['error']== "Verification failed"){
              Get.offNamed(RoutesConstants.profileVerifyRejectScreen);
            }
              update();
            }
            else if (line.startsWith('event: ')) {
              final eventType = line.substring(7).trim();
              log("🎯 Event: $eventType");

              if (eventType == 'complete' && !isCompleted) {
                isCompleted = true;
              }
            }
          } catch (e) {
            log("⚠️ Parse error for line: $line - Error: $e");
          }
        },
        onError: (error) {
          log("❌ Stream Error: $error");
          sendProfilePhotoLoader.value = false;
          onComplete();
          update();

          if (context.mounted) {
            Get.snackbar(
              'Error',
              'Verification failed: $error',
              backgroundColor: Colors.red,
              colorText: Colors.white,
              duration: const Duration(seconds: 5),
            );
          }
        },
        onDone: () {
          log("✅ Stream completed");
          sendProfilePhotoLoader.value = false;

          if (!isCompleted) {
            onComplete();
            if (context.mounted) {
              Get.snackbar(
                'Error',
                'Verification incomplete. Please try again.',
                backgroundColor: Colors.orange,
                colorText: Colors.white,
                duration: const Duration(seconds: 5),
              );
            }
          }
          update();
        },
        cancelOnError: false,
      );

    } catch (e) {
      log("❌ Verification Error: $e");
      sendProfilePhotoLoader.value = false;
      onComplete();
      update();

      if (context.mounted) {
        Get.snackbar(
          'Error',
          'Failed to verify: ${e.toString()}',
          backgroundColor: Colors.red,
          colorText: Colors.white,
          duration: const Duration(seconds: 5),
        );
      }
    }
  }


  void _scrollListener() {
    isUserScrolling = true;

    double offset = planScroll.offset;
    double cardWidth = 350 + 32; // item width + padding

    int index = (offset / cardWidth).round();

    if (currentPlanIndex.value != index) {
      currentPlanIndex.value = index;
      update();
    }
  }

  // NEW: Auto-center the card when user stops scrolling
  Future<void> onScrollEnd() async {
    await Future.delayed(Duration(milliseconds: 80)); // debounce

    if (isUserScrolling) {
      isUserScrolling = false;

      double cardWidth = 350 + 32;
      double targetOffset = currentPlanIndex.value * cardWidth;

      planScroll.animateTo(
        targetOffset,
        duration: Duration(milliseconds: 350),
        curve: Curves.easeOut,
      );
    }
  }

  ProfileDataResponseModel? getProfileDataResponseModel;
  Rx<ProfileDataResponseModel> afterAPIGetProfileDataResponseModel =
      ProfileDataResponseModel().obs;

  Rx<UserDataModel> userProfileModel = UserDataModel().obs;

  // Reactive profile model
  Rx<ProfileDataModel?> profile = Rx<ProfileDataModel?>(null);

  List<String> week = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];

  getProfileDataAPI({required BuildContext context}) async {
    profileLoader.value = true;
    update();

    getProfileDataResponseModel = await authenticationAPIRepository
        .getProfileDataRepo(context: context);
    if (getProfileDataResponseModel != null) {
      afterAPIGetProfileDataResponseModel.value = getProfileDataResponseModel!;

      if (afterAPIGetProfileDataResponseModel.value.user != null) {
        userProfileModel.value =
            afterAPIGetProfileDataResponseModel.value.user!;
        profileLoader.value = false;
        update();
      }
      // if (afterAPIGetProfileDataResponseModel.value.profileCompleted != null &&
      //     afterAPIGetProfileDataResponseModel.value.profileCompleted!) {
      //   profileLoader.value = false;
      //   update();
      // }
    }
  }
}
