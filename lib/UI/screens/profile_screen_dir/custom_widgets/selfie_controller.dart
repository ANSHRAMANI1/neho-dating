import 'dart:developer';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/screens/profile_screen_dir/profile_screen_controller.dart';

class SelfieController extends GetxController {
  CameraController? camController;
  RxBool isInitialized = false.obs;
  RxBool isUploading = false.obs;


  RxDouble uploadProgress = 0.0.obs;


  @override
  void onInit() {
    super.onInit();

    initCamera();
  }

  Future<void> initCamera() async {
    final cameras = await availableCameras();
    final front = cameras.firstWhere((c) => c.lensDirection == CameraLensDirection.front);
    camController = CameraController(front, ResolutionPreset.high, enableAudio: false);
    await camController!.initialize();
    isInitialized.value = true;
  }

  Future<void> takeSelfie(BuildContext context, dynamic profileController) async {
    if (camController == null || !camController!.value.isInitialized) {
      log("❌ Camera not initialized");
      Get.snackbar('Error', 'Camera not ready. Please try again.');
      return;
    }

    try {
      log("📸 Taking picture...");
      final image = await camController!.takePicture();
      log("✅ Picture captured: ${image.path}");

      // Show loader
      isUploading.value = true;
      uploadProgress.value = 0.0;

      update();

      // Call API
      final pController = profileController as ProfileScreenController;
      if(context.mounted) {
        await pController.sendProfilePhotoForVerify(
          context: context,
          profileImage: image,
          onProgress: (double progress, String message) {
            log("📊 Progress update: $progress% - $message");
            uploadProgress.value = progress;

            update();
          },
          onComplete: () {
            log("✅ Upload complete callback");
            isUploading.value = false;
            update();
          },
        );
      }
    } catch (e) {
      log("❌ Capture Error: $e");
      isUploading.value = false;
      update();

      if (context.mounted) {
        Get.snackbar(
          'Error',
          'Failed to capture image: ${e.toString()}',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    }
  }
  @override
  void onClose() {
    camController?.dispose();
    super.onClose();
  }
}