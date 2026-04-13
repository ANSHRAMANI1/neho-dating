

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/profile_screen_dir/custom_widgets/selfie_controller.dart';
import 'package:neho_app/UI/screens/profile_screen_dir/profile_screen_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';

class SelfieCameraScreen extends StatelessWidget {
  const SelfieCameraScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = Get.put(SelfieController());
    final profileController = Get.find<ProfileScreenController>();
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Obx(
            () => controller.isInitialized.value
                ? Center(child: CameraPreview(controller.camController!))
                : const Center(child: CircularProgressIndicator()),
          ),

          Positioned(
            top: 80,
            left: 10,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white, size: 30),
              onPressed: () => Get.back(),
            ),
          ),

          // 4. Capture Button
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 100),
              child: GestureDetector(
                onTap: () => controller.takeSelfie(context, profileController),
                child: Container(
                  height: 80,
                  width: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 5),
                  ),
                  child: Center(
                    child: Container(
                      height: 60,
                      width: 60,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          Obx(() {
            if (controller.isUploading.value) {
              return Container(
                height: double.infinity,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: customColors.brandColor,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: SizedBox(
                        height: 100,
                        width: 100,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [


                        Center(child: SizedBox(height: 74,width: 74,
                                        child: CircularProgressIndicator( value: controller.uploadProgress.value / 100,
                                          backgroundColor: customColors.loginUpperBgColor,
                                          valueColor: AlwaysStoppedAnimation<Color>(customColors.onBoardProfileColor??Color(0XFFEB4CFF)),
                                          strokeCap: StrokeCap.round,strokeWidth: 5,

                                        ).paddingAll(4),
                                      ),
                                    ),

                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    CustomBaseTextWidget(
                      title: AppConstants.profileVerifyProcessTitle.tr,
                      titleColor: customColors.onBoardTitleColor,
                      fontSize: 32,
                      fontFamily: FontConstant.archivoBold,
                      titleTextAlign: TextAlign.center,
                    ).paddingSymmetric(horizontal: 20),

                    const SizedBox(height: 8),
                    // Static description
                    CustomBaseTextWidget(
                      title: AppConstants.profileVerifyProcessDes.tr,
                      titleColor: customColors.onBoardDescColor,
                      fontSize: 18,
                      fontFamily: FontConstant.archivoRegular,
                      titleTextAlign: TextAlign.center,
                    ).paddingSymmetric(horizontal: 30),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          }),
        ],
      ),
    );
  }
}


