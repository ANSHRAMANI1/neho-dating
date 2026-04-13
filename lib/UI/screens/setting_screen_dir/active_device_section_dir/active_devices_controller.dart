import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

import '../../../../infrastructure/commons/constants/app_constants.dart';
import '../../../../infrastructure/commons/constants/font_constant.dart';
import '../../../../infrastructure/commons/constants/image_constants.dart';
import '../../../../infrastructure/commons/constants/method_constants.dart';
import '../../../../infrastructure/models/responses/devices_data_response_model.dart';
import '../../../common_widgets/neho_custom_glass_effect_button.dart';
import '../../../commons/text_widgets/base/custom_base_text_widget.dart';

class ActiveDevicesController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  ActiveDevicesController({required this.authenticationAPIRepository});

  @override
  void onInit() {

    getDevicesDataAPI(context: Get.context!);
    detectCurrentDevice();
    update();
    super.onInit();
  }

  Future<void> showNehoCommonGlassBottomSheet({required BuildContext context, required Widget child, double? height, String? title}) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      // constraints: BoxConstraints(minHeight: 0, maxHeight: height ?? MediaQuery.of(context).size.height * 0.45),
      builder: (navigatorContext) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;

        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: GlassContainer(
            height: height,
            width: MediaQuery.of(context).size.width,
            gradient: LinearGradient(
              colors: [Colors.white.withValues(alpha: 0.8), Colors.white.withValues(alpha: 0.6), Colors.white.withValues(alpha: 0.4)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderGradient: LinearGradient(
              colors: [
                Colors.white.withValues(alpha: 0.4),
                Colors.white.withValues(alpha: 0.2),
                Colors.transparent,
                Colors.white.withValues(alpha: 0.4),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              stops: const [0.0, 0.5, 0.6, 1.0],
            ),
            blur: 10.0,
            borderWidth: 1,
            shadowColor: Colors.transparent,
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),

            child: Column(
              children: [
                // TOP HANDLE
                Padding(
                  padding: const EdgeInsets.only(top: 8.0, bottom: 2),
                  child: Container(
                    width: 40,
                    height: 6,
                    decoration: ShapeDecoration(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
                      color: customColors.toggleColor?.withValues(alpha: 0.6),
                    ),
                  ),
                ),

                // CLOSE BUTTON
                Container(
                  height: 64,
                  padding: const EdgeInsets.only(right: 16, left: 16, top: 4),
                  child: Row(
                    mainAxisAlignment: title != null ? MainAxisAlignment.spaceBetween : MainAxisAlignment.end,
                    children: [
                      title != null
                          ? CustomBaseTextWidget(
                              title: title,
                              titleColor: customColors.onBoardTitleColor,
                              fontFamily: FontConstant.archivoMedium,
                              fontSize: 20,
                            )
                          : SizedBox(),
                      NehoCustomGlassEffectButton2(onTap: () => Navigator.pop(navigatorContext), imagePath: ImageConstants.closeIcon),
                    ],
                  ),
                ),

                // MAIN USER CONTENT
                Expanded(
                  child: SingleChildScrollView(padding: const EdgeInsets.symmetric(horizontal: 16), child: child),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  DevicesDataResponseModel? getDevicesDataResponseModel;
  Rx<DevicesDataResponseModel> afterAPIGetDevicesDataResponseModel = DevicesDataResponseModel().obs;
RxBool devicesLoader = false.obs;
// RxString devicesName = "".obs;
  RxString currentDeviceName = "".obs;

  Future<void> detectCurrentDevice() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      AndroidDeviceInfo android = await deviceInfo.androidInfo;
      currentDeviceName.value = android.name;
    } else if (Platform.isIOS) {
      IosDeviceInfo ios = await deviceInfo.iosInfo;
      currentDeviceName.value = ios.name ;
    }
  }

  getDevicesDataAPI({required BuildContext context}) async {
    devicesLoader.value = true;
    update();

    getDevicesDataResponseModel = await authenticationAPIRepository.getDevicesDataRepo(context: context);
    if (getDevicesDataResponseModel != null) {
      afterAPIGetDevicesDataResponseModel.value = getDevicesDataResponseModel!;


      devicesLoader.value = false;

      update();
      // if (afterAPIGetProfileDataResponseModel.value.profileCompleted != null &&
      //     afterAPIGetProfileDataResponseModel.value.profileCompleted!) {
      //   profileLoader.value = false;
      //   update();
      // }
    }
  }
  RxBool logoutDeviceLoader = false.obs;

  RxMap<String, dynamic> afterAPILogoutDeviceResponseModel =
      <String, dynamic>{}.obs;
  Map<String, dynamic>? logoutDeviceResponseModel;
  callLogOutDevicesAPI({required BuildContext context,required String deviceId}) async {

    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    logoutDeviceLoader.value = true;
    update();

    logoutDeviceResponseModel = await authenticationAPIRepository
        .deviceLogoutCallRepo(
      context: Get.context!,
      deviceLogoutRequestModel: {
        "device_id": deviceId,
         },
    );

    if (logoutDeviceResponseModel != null) {
      afterAPILogoutDeviceResponseModel.value = logoutDeviceResponseModel!;

      log(
        "logoutDeviceResponseModel : ${jsonEncode(afterAPILogoutDeviceResponseModel)}",
      );

      if (afterAPILogoutDeviceResponseModel["message"] != null &&
          afterAPILogoutDeviceResponseModel["message"]!.isNotEmpty && afterAPILogoutDeviceResponseModel["message"].startsWith("Logged out from device successfully")) {

        if (context.mounted) {
          MethodConstants.showCustomToastNotification(
            message: AppConstants.deviceLogout.tr,
            status: 0,
            title: AppConstants.successText.tr,
            toastColor: customColors.successColor!,
            context: context,
          );
        }
        Get.back();
        if(context.mounted) {
          getDevicesDataAPI(context: context);
        }

        // Get.toNamed(RoutesConstants.passwordResetSuccessScreen);
        // Get.toNamed(RoutesConstants.resetPasswordSuccessScreen);
      }
      logoutDeviceLoader.value = false;
      update();
    } else {
      logoutDeviceLoader.value = false;
      update();
    }
  }
}
