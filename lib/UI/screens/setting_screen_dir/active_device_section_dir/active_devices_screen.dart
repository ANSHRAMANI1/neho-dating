
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/behaviour/behaviour.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import '../../../common_widgets/neho_custom_button.dart';
import 'active_devices_controller.dart';
import 'package:intl/intl.dart';

class ActiveDevicesScreen extends GetView<ActiveDevicesController> {
  const ActiveDevicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ActiveDevicesController>(
      init: ActiveDevicesController(authenticationAPIRepository: Get.find()),
      builder: (ActiveDevicesController controller) {
        final allDevices = controller.getDevicesDataResponseModel?.devices ?? [];

// FIND CURRENT DEVICE BY NAME
        final currentDevice = allDevices.firstWhereOrNull(
              (d) => d.deviceName?.trim().toLowerCase() ==
              controller.currentDeviceName.value.trim().toLowerCase(),
        );

// REMOVE CURRENT DEVICE FROM LIST
        final otherDevices = allDevices.where((d) =>
        d.deviceName?.trim().toLowerCase() !=
            controller.currentDeviceName.value.trim().toLowerCase()
        ).toList();

        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return  Scaffold(
          backgroundColor: customColors.brandColor,
          body: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  Theme.of(context).brightness == Brightness.light ? ImageConstants.noiseBgLight : ImageConstants.noiseBgDark,
                ),
              ),
            ),
            child: Column(
              children: [
                SizedBox(height: MediaQuery.of(context).padding.top),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: 72,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        NehoCustomGlassEffectButton(
                          onTap: () {
                            Get.back();
                          },
                        ),
                        /*CustomInkWell(
                                    onTap: () {
                                      Get.back();
                                    },
                                    child: SizedBox(
                                      width: 48,
                                      height: 40,
                                      child: SvgPicture.asset(
                                        ImageConstants.navbarBackArrow,
                                        colorFilter: ColorFilter.mode(customColors.onBoardTitleColor!, BlendMode.srcIn),
                                      ),
                                    ),
                                  ),*/
                      ],
                    ),
                  ),
                ),

                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomBaseTextWidget(
                          title: AppConstants.activeDevicesTitle.tr,
                          fontSize: 32,
                          fontFamily: FontConstant.archivoBold,
                          titleColor: customColors.onBoardTitleColor,
                          height: 1.25,
                        ),
                        CustomBaseTextWidget(
                          title: AppConstants.activeDevicesDes.tr,
                          fontSize: 18,
                          fontFamily: FontConstant.archivoRegular,
                          titleColor: customColors.onBoardDescColor,
                          height: 1.25,
                        ),
                      ],
                    ),
                  ).paddingOnly(top: 16),
                ),

                Expanded(
                  child: ScrollConfiguration(
                    behavior: MyBehavior(),
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (currentDevice != null)
                              NehoProfileRowTile2(
                                title: currentDevice.deviceName ?? AppConstants.thisDevice.tr,
                                subtitle: DateFormat("dd MMM, HH:mm").format(DateTime.parse(currentDevice.lastActive ?? '')),
                                subtitleGreen: true,
                                subtitle2: AppConstants.thisDevice.tr,
                                leadingIcon: ImageConstants.activeDevicesIcon,
                                showTrailingIcon: false,
                              ),

                            (otherDevices.isNotEmpty)?CustomBaseTextWidget(
                              title: AppConstants.seeLoginTitle.tr,
                              titleColor: customColors.onBoardTitleColor,
                              fontFamily: FontConstant.archivoMedium,
                              fontSize: 16,
                            ):SizedBox(),


                            if (controller.devicesLoader.value) ...[
                              Center(child: CircularProgressIndicator()),
                            ] else if (otherDevices.isEmpty) ...[
                              SizedBox()
                              // Center(heightFactor: 15,child: CustomBaseTextWidget(title: "No Other devices found", titleColor: customColors.onBoardDescColor)),
                            ] else ...[
                              ...List.generate(otherDevices.length, (index) {
                                final device = otherDevices[index];
                                return NehoProfileRowTile2(
                                  title: device.deviceName ?? '',
                                  subtitle: DateFormat(
                                    "dd MMM, HH:mm",
                                  ).format(DateTime.parse(device.lastActive ?? '')),
                                  subtitle2: device.isCurrent == true
                                      ? AppConstants.currentlyActive.tr
                                      : AppConstants.notActive.tr,
                                  subtitleGreen: false,
                                  leadingIcon: ImageConstants.activeDevicesIcon,
                                  onTap: () {
                                    controller.showNehoCommonGlassBottomSheet(
                                      context: context,
                                      height: MediaQuery.of(context).size.height * 0.47,

                                      child: Column(
                                        children: [
                                          SvgPicture.asset(ImageConstants.logoutEmojiIcon),
                                          CustomBaseTextWidget(
                                            maxLine: 1,
                                            title: AppConstants.logoutFrom.tr,
                                            titleTextAlign: TextAlign.center,
                                            titleColor: customColors.onBoardTitleColor,
                                            fontFamily: FontConstant.archivoSemiBold,
                                            fontSize: 24,
                                          ).paddingSymmetric(horizontal: 30),
                                          CustomBaseTextWidget(
                                            maxLine: 1,
                                            title: device.deviceName ?? '',
                                            titleTextAlign: TextAlign.center,
                                            titleColor: customColors.onBoardTitleColor,
                                            fontFamily: FontConstant.archivoSemiBold,
                                            fontSize: 24,
                                          ).paddingSymmetric(horizontal: 30),
                                          const SizedBox(height: 4),
                                          /// SUBTITLE
                                          CustomBaseTextWidget(
                                            titleTextAlign: TextAlign.center,
                                            title: AppConstants.logoutFromDes.tr,
                                            titleColor: customColors.onBoardDescColor,
                                            fontFamily: FontConstant.archivoRegular,
                                            fontSize: 16,
                                          ).paddingSymmetric(horizontal: 25),

                                          const SizedBox(height: 32),
                                          NehoCustomButton(
                                            buttonText: AppConstants.logout.tr,
                                            onCustomButtonTap: () {
                                              controller.callLogOutDevicesAPI(
                                                context: context,
                                                deviceId: device.deviceId ?? '',
                                              );

                                              // Get.back();
                                            },
                                            isPrimary: true,titleColor: Colors.white,
                                            color: customColors.redColor,
                                          ),
                                          const SizedBox(height: 32),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              }),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class NehoProfileRowTile2 extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? subtitle2;
  final bool? subtitleGreen;
  final String leadingIcon;
  final VoidCallback? onTap;

  /// custom color for next icon
  final Color? leadingIconColor;

  /// NEW: hide/show next icon
  final bool showTrailingIcon;

  const NehoProfileRowTile2({
    super.key,
    required this.title,
    required this.leadingIcon,
    this.subtitle,
    this.subtitle2,
    this.subtitleGreen,
    this.onTap,
    this.leadingIconColor,
    this.showTrailingIcon = true, // default: show
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return InkWell(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          NehoCustomGlassEffectButton(onTap: onTap ?? () {}, imagePath: leadingIcon, iconColor: leadingIconColor).paddingOnly(right: 12),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomBaseTextWidget(title: title, titleColor: customColors.onBoardTitleColor, fontFamily: FontConstant.archivoMedium, fontSize: 16),
              subtitle != null
                  ? SizedBox(
                      width: MediaQuery.of(context).size.width/100*55,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomBaseTextWidget(
                            maxLine: 1,
                            title: subtitle!,
                            titleColor: customColors.onBoardDescColor,
                            fontFamily: FontConstant.archivoRegular,
                            fontSize: 12,
                          ),
                          CustomBaseTextWidget(
                            maxLine: 1,
                            title: " • ",
                            titleColor: customColors.onBoardDescColor,
                            fontFamily: FontConstant.archivoRegular,
                            fontSize: 12,
                          ),
                          CustomBaseTextWidget(
                            maxLine: 1,
                            title: subtitle2!,
                            titleColor: subtitleGreen! ? customColors.greenColor : customColors.onBoardDescColor,
                            fontFamily: FontConstant.archivoRegular,
                            fontSize: 12,
                          ),
                        ],
                      ),
                    )
                  : const SizedBox(),
            ],
          ),

          Spacer(),

          /// SHOW/HIDE TRAILING ICON
          if (showTrailingIcon)
            SvgPicture.asset(
              ImageConstants.nextIcon,
              // colorFilter: leadingIconColor != null
              //     ? ColorFilter.mode(leadingIconColor!, BlendMode.srcIn)
              //     : null,
            ).paddingSymmetric(horizontal: 15),
        ],
      ).paddingSymmetric(vertical: 12,horizontal: 10),
    );
  }
}
