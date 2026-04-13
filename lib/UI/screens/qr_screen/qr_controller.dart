import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/screens/qr_screen/API_provider/qr_api_provider.dart';
import 'package:neho_app/UI/screens/qr_screen/Models/qr_model.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';
import 'package:permission_handler/permission_handler.dart';

class QrController extends GetxController
    with GetTickerProviderStateMixin {

  UserDataModel storedUserDataModel = UserDataModel();
  final QRCodeApiProvider qrCodeApiProvider = QRCodeApiProvider();
  QrModel? qrModel;
  @override
  Future<void> onInit() async {
    // TODO: implement onInit
    loadProfileData();
    qrModel = await loadQRData();
    initializeScanner();
    checkCameraPermission();
    super.onInit();
  }

  loadProfileData()async{
    String? getUserDetailString = await SharedPreferenceService.getUserDetail;
    if (getUserDetailString != null) {
      storedUserDataModel = userDataModelFromJson(getUserDetailString);
      update();
      log("User data model detail ===>${jsonEncode(storedUserDataModel)}");
    }
  }

  Future<QrModel> loadQRData() async{
    String authToken = await SharedPreferenceService.getAuthToken;
    final getQRData = await qrCodeApiProvider
        .getMyQRCodes(authToken);
    return QrModel.fromJson(getQRData.body ?? {});
  }

  late MobileScannerController scannerController;

  final RxBool isScanning = true.obs;
  final RxBool hasPermission = false.obs;
  final RxBool isFlashOn = false.obs;
  final RxBool isFrontCamera = false.obs;
  final RxString scannedCode = ''.obs;

  void initializeScanner() {
    scannerController = MobileScannerController(
      detectionSpeed: DetectionSpeed.normal,
      facing: CameraFacing.back,
      torchEnabled: false,
    );
  }

  Future<void> checkCameraPermission() async {
    final status = await Permission.camera.status;

    if (status.isGranted) {
      hasPermission.value = true;
    } else if (status.isDenied) {
      final result = await Permission.camera.request();
      hasPermission.value = result.isGranted;

      if (!result.isGranted) {
        Get.snackbar(
          'Permission Denied',
          'Camera permission is required to scan QR codes',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } else if (status.isPermanentlyDenied) {
      hasPermission.value = false;
      showPermissionDialog();
    }
  }

  void showPermissionDialog() {
    Get.defaultDialog(
      title: 'Camera Permission Required',
      middleText: 'Please enable camera permission from settings to scan QR codes',
      textConfirm: 'Open Settings',
      textCancel: 'Cancel',
      onConfirm: () {
        openAppSettings();
        Get.back();
      },
    );
  }

  void onQRCodeDetected(BarcodeCapture capture, context) {
    // if (!isScanning.value) return;
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    final List<Barcode> barcodes = capture.barcodes;

    if (barcodes.isNotEmpty) {
      final String? code = barcodes.first.rawValue;

      if (code != null && code.isNotEmpty) {
        isScanning.value = false;
        scannedCode.value = code;
        log("User code extract data ===> ${extractUsername(code)}");
        if(extractUsername(code) != "abhi-neho" || extractUsername(code) != ""){
          Get.offNamed(RoutesConstants.otherUserProfile,arguments: {"isLikeSent":false,"profileUserId": extractUsername(code)});
        }else{
          MethodConstants.showCustomToastNotification(
            message: "",
            status: 0,
            title: "Profile not found!",
            toastColor: customColors.successColor!,
            context: context,
          );
        }
        // Handle the scanned QR code
        // handleScannedCode(code);
      }
    }
  }

  String extractUsername(String url) {
    final uri = Uri.parse(url);
    return uri.pathSegments.isNotEmpty ? uri.pathSegments.last : "";
  }

  void handleScannedCode(String code) {
    log('Scanned QR Code: $code');

    // Check if it's a valid deep link
    if (isValidDeepLink(code)) {
      processDeepLink(code);
    } else {
      // Show the scanned code
      Get.defaultDialog(
        title: 'Scanned Code',
        middleText: code,
        textConfirm: 'OK',
        onConfirm: () {
          Get.back();
          resumeScanning();
        },
      );
    }
  }

  bool isValidDeepLink(String code) {
    // Check if the code is a valid URL for your app
    return code.startsWith('https://nehodating.com/') ||
        code.startsWith('nehodating://');
  }

  void processDeepLink(String deepLink) {
    try {
      final uri = Uri.parse(deepLink);
      final segments = uri.pathSegments;

      if (segments.isNotEmpty) {
        final route = segments[0];

        switch (route) {
          case 'profile':
            if (segments.length > 1) {
              final username = segments[1];

              Get.back(); // Close scanner
              Get.toNamed('/profile/$username');

              Get.snackbar(
                'Success',
                'Opening profile...',
                snackPosition: SnackPosition.BOTTOM,
                duration: Duration(seconds: 2),
              );
            }
            break;

          case 'chat':
            if (segments.length > 1) {
              final chatId = segments[1];
              Get.back();
              Get.toNamed('/chat/$chatId');
            }
            break;

          default:
            Get.snackbar(
              'Invalid QR Code',
              'This QR code is not recognized',
              snackPosition: SnackPosition.BOTTOM,
            );
            resumeScanning();
        }
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Invalid QR code format',
        snackPosition: SnackPosition.BOTTOM,
      );
      resumeScanning();
    }
  }

  void toggleFlash() {
    isFlashOn.value = !isFlashOn.value;
    scannerController.toggleTorch();
  }

  void switchCamera() {
    isFrontCamera.value = !isFrontCamera.value;
    scannerController.switchCamera();
  }

  void resumeScanning() {
    isScanning.value = true;
    scannedCode.value = '';
  }

  @override
  void onClose() {
    scannerController.dispose();
    super.onClose();
  }

}

