import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/screens/setting_screen_dir/setting_screen_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import '../../../infrastructure/commons/constants/app_constants.dart';
import '../../../infrastructure/commons/constants/app_routes.dart';
import '../../../infrastructure/commons/constants/font_constant.dart';
import '../../common_widgets/PhoneField/neho_animated_switch.dart';

import '../../common_widgets/neho_custom_button.dart';
import '../edit_profile_screen_dir/edit_profile_screen.dart';
import '../profile_inner_flow_screens_dir/profile_inner_common_widgets.dart';

class SettingScreen extends GetView<SettingScreenController> {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingScreenController>(
      init: SettingScreenController(authenticationAPIRepository: Get.find()),
      builder: (SettingScreenController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return  Material(
          color: customColors.brandColor,
          child: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  Theme.of(context).brightness == Brightness.light
                      ? ImageConstants.noiseBgLight
                      : ImageConstants.noiseBgDark,
                ),
                fit: BoxFit.cover,
              ),
              color: customColors.brandColor,
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: MediaQuery
                      .of(context)
                      .padding
                      .top),
                  SizedBox(
                    width: MediaQuery
                        .of(context)
                        .size
                        .width,
                    height: 72,
                    // padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        NehoCustomGlassEffectButton(
                          onTap: () {
                            Get.back();
                          },
                          imagePath: ImageConstants.backIcon,
                        ),
                        SizedBox(width: 12),
                        CustomBaseTextWidget(
                          title: AppConstants.settings.tr,
                          titleColor: customColors.onBoardTitleColor,
                          fontFamily: FontConstant.archivoMedium,
                          fontSize: 24,
                        ),
                      ],
                    ),
                  ),
                  CustomBaseTextWidget(
                    title: AppConstants.accountSecurity.tr,
                    titleColor: customColors.onBoardTitleColor,
                    fontFamily: FontConstant.archivoSemiBold,
                    fontSize: 20,
                  ),

                  NehoProfileRowTile(
                    title: AppConstants.changePassword.tr,
                    leadingIconColor: customColors.onBoardTitleColor,
                    leadingIcon: ImageConstants.passwordLockIcon,
                    onTap: () {
                      Get.toNamed(RoutesConstants.changePasswordSettingProfileScreen);
                    },
                  ),
                  NehoProfileRowTile(
                    title: AppConstants.notificationSetting.tr,

                    leadingIconColor: customColors.onBoardTitleColor,
                    leadingIcon: ImageConstants.notificationIcon,
                    onTap: () {
                      Get.toNamed(RoutesConstants.notificationSettingScreen);
                    },
                  ),
                  NehoProfileRowTile(
                    title: AppConstants.activeDevices.tr,

                    leadingIconColor: customColors.onBoardTitleColor,
                    leadingIcon: ImageConstants.activeDevicesIcon,
                    onTap: () {Get.toNamed(RoutesConstants.activeDevicesScreen);},
                  ),
                  // NehoProfileRowTile(
                  //   title: AppConstants.snoozeMode.tr,
                  //
                  //   leadingIconColor: customColors.onBoardTitleColor,
                  //   leadingIcon: ImageConstants.snoozeModeIcon,
                  //   onTap: () {},
                  // ),
                  SizedBox(height: 8),
                  CustomBaseTextWidget(
                    title: AppConstants.activeStatus.tr,
                    titleColor: customColors.onBoardTitleColor,
                    fontFamily: FontConstant.archivoSemiBold,
                    fontSize: 20,
                  ),
                  SizedBox(height: 8),
                  NehoSettingsTile(
                    title: AppConstants.showActiveStatusBadge.tr,
                    titleColor: customColors.onBoardTitleColor,
                    leadingIconColor: customColors.onBoardTitleColor,
                    leadingIcon: ImageConstants.activeStatusIcon,
                    onTap: () {},
                    trailing: NehoAnimatedSwitch(
                      value: controller.activityStatus,
                      activeColor: customColors.onBoardTitleColor,
                      inactiveColor: customColors.customTextFieldFilledColor,
                      knobColor: customColors.toggleColor,
                    ),
                  ),
                  SizedBox(height: 8),
                  // CustomBaseTextWidget(
                  //   title: AppConstants.theme.tr,
                  //   titleColor: customColors.onBoardTitleColor,
                  //   fontFamily: FontConstant.archivoSemiBold,
                  //   fontSize: 20,
                  // ),
                  // SizedBox(height: 8),
                  // NehoSettingsTile(
                  //   title: AppConstants.darkMode.tr,
                  //   titleColor: customColors.onBoardTitleColor,
                  //   leadingIconColor: customColors.onBoardTitleColor,
                  //   leadingIcon: ImageConstants.darkModeIcon,
                  //   onTap: () {
                  //
                  //     controller.changeTheme(0);
                  //     controller.update();
                  //   },
                  //   trailing: Container(
                  //     width: 20,
                  //     height: 20,
                  //     decoration: BoxDecoration(
                  //       color: Colors.transparent,
                  //       shape: BoxShape.circle,
                  //       border: Border.all(
                  //         color: controller.selectedTheme.value == 0 ? customColors.onBoardTitleColor! : customColors.customTextFieldBorderColor!,
                  //         width: controller.selectedTheme.value == 0 ? 6.0 : 1,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  // NehoSettingsTile(
                  //   title: AppConstants.lightMode.tr,
                  //   titleColor: customColors.onBoardTitleColor,
                  //   leadingIconColor: customColors.onBoardTitleColor,
                  //   leadingIcon: ImageConstants.lightModeIcon,
                  //   trailing: Container(
                  //     width: 20,
                  //     height: 20,
                  //     decoration: BoxDecoration(
                  //       color: Colors.transparent,
                  //       shape: BoxShape.circle,
                  //       border: Border.all(
                  //         color: controller.selectedTheme.value == 1 ? customColors.onBoardTitleColor! : customColors.customTextFieldBorderColor!,
                  //         width: controller.selectedTheme.value == 1 ? 6.0 : 1,
                  //       ),
                  //     ),
                  //   ),
                  //   onTap: () {
                  //     controller.changeTheme(1);
                  //
                  //     controller.update();
                  //   },
                  // ),

                  CustomBaseTextWidget(
                    title: AppConstants.more.tr,
                    titleColor: customColors.onBoardTitleColor,
                    fontFamily: FontConstant.archivoSemiBold,
                    fontSize: 20,
                  ),
                  SizedBox(height: 8),
                  NehoProfileRowTile(
                    title: AppConstants.termsPrivacy.tr,

                    leadingIconColor: customColors.onBoardTitleColor,
                    leadingIcon: ImageConstants.termPrivacyIcon,
                    onTap: () {},
                  ),
                  NehoProfileRowTile(
                    title: AppConstants.privacyPolicy.tr,

                    leadingIconColor: customColors.onBoardTitleColor,
                    leadingIcon: ImageConstants.privacyPolicyIcon,
                    onTap: () {},
                  ),
                  NehoProfileRowTile(
                    title: AppConstants.contactUs.tr,

                    leadingIconColor: customColors.onBoardTitleColor,
                    leadingIcon: ImageConstants.contactUsIcon,
                    onTap: () {
                      controller.showNehoCommonGlassBottomSheet(
                          context: context,
                          height: MediaQuery
                              .of(context)
                              .size
                              .height * 0.70,

                          child: Column(
                            children: [

                              CustomBaseTextWidget(
                                maxLine: 2,
                                title: AppConstants.contactUsTitle.tr,
                                titleTextAlign: TextAlign.center,
                                titleColor: customColors.onBoardTitleColor,
                                fontFamily: FontConstant.archivoSemiBold,
                                fontSize: 24,
                              ),

                              /// SUBTITLE
                              CustomBaseTextWidget(
                                maxLine: 2,
                                titleTextAlign: TextAlign.center,
                                title: AppConstants.contactUsDes.tr,
                                titleColor: customColors.onBoardTitleColor,
                                fontFamily: FontConstant.archivoRegular,
                                fontSize: 16,
                              ).paddingSymmetric(horizontal: 25),
                              const SizedBox(height: 24),
                              Obx(() {
                                return NehoSelectableList(
                                  options: controller.contactTopicList,
                                  selectedList: controller.contactTopicSelected.toList(),
                                  showTrailing: true,
                                  onSelect: (value) {
                                    controller.updateContactTopic(value ,context,customColors);
                                  },
                                );
                              }),
                              const SizedBox(height: 10),

                            ],
                          )

                      );
                    },
                  ),
                  NehoProfileRowTile(
                    title: AppConstants.faq.tr,

                    leadingIconColor: customColors.onBoardTitleColor,
                    leadingIcon: ImageConstants.faqIcon,
                    onTap: () {},
                  ),
                  // NehoProfileRowTile(
                  //   title: AppConstants.syncSystem.tr,
                  //   subtitle: "25.09.2025",
                  //   leadingIconColor: customColors.onBoardTitleColor,
                  //   leadingIcon: ImageConstants.syncSystemIcon,
                  //   onTap: () {},
                  // ),
                  CustomBaseTextWidget(
                    title: AppConstants.accountAction.tr,
                    titleColor: customColors.onBoardTitleColor,
                    fontFamily: FontConstant.archivoSemiBold,
                    fontSize: 20,
                  ),
                  SizedBox(height: 8),
                  NehoProfileRowTile(
                    title: AppConstants.logout1.tr,
                    showTrailingIcon: false,

                    leadingIconColor: customColors.onBoardTitleColor,
                    leadingIcon: ImageConstants.logoutIcon,
                    onTap: () {
                      controller.showNehoCommonGlassBottomSheet(
                        context: context,
                        height: MediaQuery
                            .of(context)
                            .size
                            .height * 0.55,

                        child: Column(
                          children: [
                            SvgPicture.asset(ImageConstants.logoutEmojiIcon),
                            CustomBaseTextWidget(
                              maxLine: 2,
                              title: AppConstants.logoutTitle.tr,
                              titleTextAlign: TextAlign.center,
                              titleColor: customColors.onBoardTitleColor,
                              fontFamily: FontConstant.archivoSemiBold,
                              fontSize: 24,
                            ).paddingSymmetric(horizontal: 30),

                            /// SUBTITLE
                            CustomBaseTextWidget(
                              maxLine: 2,
                              titleTextAlign: TextAlign.center,
                              title: AppConstants.logoutDes.tr,
                              titleColor: customColors.onBoardTitleColor,
                              fontFamily: FontConstant.archivoRegular,
                              fontSize: 16,
                            ).paddingSymmetric(horizontal: 25),

                            const SizedBox(height: 16),
                            NehoCustomButton(
                              buttonText: AppConstants.logoutYes.tr,
                              color: customColors.redColor,
                              onCustomButtonTap: () async {
                                controller.logOutAPI(context: context);

                                // Get.offAllNamed(RoutesConstants.loginScreen);
                              },
                              isPrimary: true,titleColor: Colors.white
                            ),
                            const SizedBox(height: 10),
                            NehoCustomButton(buttonText: AppConstants.logoutNo.tr, onCustomButtonTap: () {
                              Get.back();
                            }, isPrimary: true),
                            const SizedBox(height: 60),
                          ],
                        ),
                      );
                    },
                  ),


                  NehoProfileRowTile(
                    showTrailingIcon: false,
                    title: AppConstants.deleteAccount.tr,

                    leadingIconColor: customColors.onBoardTitleColor,
                    leadingIcon: ImageConstants.deleteAccountIcon,
                    onTap: () {
                      controller.showNehoCommonGlassBottomSheet(
                          context: context,
                          height: MediaQuery
                              .of(context)
                              .size
                              .height * 0.75,

                          child: Column(
                            children: [
                              SvgPicture.asset(ImageConstants.deleteAccountEmojiIcon),
                              CustomBaseTextWidget(
                                maxLine: 2,
                                title: AppConstants.deleteReasonTitle.tr,
                                titleTextAlign: TextAlign.center,
                                titleColor: customColors.onBoardTitleColor,
                                fontFamily: FontConstant.archivoSemiBold,
                                fontSize: 24,
                              ).paddingSymmetric(horizontal: 30),

                              /// SUBTITLE
                              CustomBaseTextWidget(
                                maxLine: 2,
                                titleTextAlign: TextAlign.center,
                                title: AppConstants.deleteReasonDes.tr,
                                titleColor: customColors.onBoardTitleColor,
                                fontFamily: FontConstant.archivoRegular,
                                fontSize: 16,
                              ).paddingSymmetric(horizontal: 25),
                              const SizedBox(height: 24),
                              Obx(() {
                                return NehoSelectableList(
                                  options: controller.deleteReasonList,
                                  selectedList: controller.deleteReasonSelected.toList(),
                                  onSelect: controller.updateDeleteReason,
                                );
                              }),
                              const SizedBox(height: 10),
                              Obx(() {
                                return controller.reasonSelected.value ? NehoCustomButton(
                                  buttonText: AppConstants.continueText.tr,
                                  onCustomButtonTap: () {
                                    Get.back();
                                    controller.showNehoCommonGlassBottomSheet(
                                      context: context,
                                      height: MediaQuery
                                          .of(context)
                                          .size
                                          .height * 0.6,

                                      child: Column(
                                        children: [
                                          SvgPicture.asset(ImageConstants.deleteRedIcon).paddingSymmetric(vertical: 18),
                                          CustomBaseTextWidget(
                                            maxLine: 2,
                                            title: AppConstants.deleteTitle.tr,
                                            titleTextAlign: TextAlign.center,
                                            titleColor: customColors.onBoardTitleColor,
                                            fontFamily: FontConstant.archivoSemiBold,
                                            fontSize: 24,
                                          ).paddingSymmetric(horizontal: 30),

                                          /// SUBTITLE
                                          CustomBaseTextWidget(
                                            titleTextAlign: TextAlign.center,
                                            title: AppConstants.deleteDes.tr,
                                            titleColor: customColors.onBoardTitleColor,
                                            fontFamily: FontConstant.archivoRegular,
                                            fontSize: 16,
                                          ).paddingSymmetric(horizontal: 24),

                                          const SizedBox(height: 26),
                                          NehoCustomButton(
                                              buttonText: AppConstants.deleteAccount.tr,
                                              onCustomButtonTap: () {
                                                controller.deleteAccountAPI(context: context);
                                              },
                                              isPrimary: true,titleColor: Colors.white,
                                              color: customColors.redColor
                                          ),
                                          const SizedBox(height: 32),
                                        ],
                                      ),
                                    );
                                  },
                                  isPrimary: true,
                                ) :
                                Container(
                                  height: 56,
                                  decoration: ShapeDecoration(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadiusGeometry.all(Radius.circular(16.0)),

                                    ),
                                    color: customColors.toggleColor?.withAlpha(50),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [

                                      CustomBaseTextWidget(
                                        title: AppConstants.continueText.tr,
                                        titleColor:
                                        customColors.onBoardDescColor
                                        ,
                                        fontSize: 16,
                                        fontFamily: FontConstant.archivoMedium,
                                      ),
                                    ],
                                  ),
                                );}),
                              const SizedBox(height: 24),

                            ],
                          )

                      );
                    },
                  ),

                  SizedBox(height: 24),
                ],
              ).paddingSymmetric(horizontal: 16),
            ),
          ),
        );
      },
    );
  }
}

class NehoSettingsTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String leadingIcon;
  final Color? leadingIconColor;
  final Color? titleColor;
  final VoidCallback? onTap;

  final Widget? trailing; // 👈 NEW PARAMETER

  const NehoSettingsTile({
    super.key,
    required this.title,
    this.subtitle,
    required this.leadingIcon,
    required this.titleColor,
    this.leadingIconColor,
    this.onTap,
    this.trailing, // 👈 NEW PARAMETER
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          /// Leading Icon
          NehoCustomGlassEffectButton(onTap: onTap ?? () {}, imagePath: leadingIcon, iconColor: leadingIconColor,borderRadius: 8,).paddingOnly(right: 12),

          /// Title + Subtitle
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomBaseTextWidget(title: title, titleColor: titleColor, fontFamily: FontConstant.archivoMedium, fontSize: 16),
              subtitle != null
                  ? CustomBaseTextWidget(
                title: subtitle!,
                // titleColor: customColors.onBoardTitleColor,
                fontFamily: FontConstant.archivoRegular,
                fontSize: 12,
              )
                  : const SizedBox(),
            ],
          ),

          const Spacer(),

          /// CUSTOM TRAILING WIDGET
          if (trailing != null) trailing!.paddingSymmetric(horizontal: 15),
        ],
      ).paddingSymmetric(vertical: 12),
    );
  }
}
