import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_shimmer.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/screens/profile_screen_dir/custom_widgets/profile_screen_header_widget.dart';
import 'package:neho_app/UI/screens/profile_screen_dir/profile_screen_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';

import 'custom_widgets/profile_bottom_sheet.dart';

class ProfileScreen extends GetView<ProfileScreenController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileScreenController>(
      init: Get.find<ProfileScreenController>(),
      builder: (ProfileScreenController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;

        return Material(
          color: customColors.brandColor,
          child: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  (Theme.of(context).brightness == Brightness.light
                      ? ImageConstants.noiseBgLight
                      : ImageConstants.noiseBgDark),
                ),
                fit: BoxFit.cover,
              ),
              //color: customColors.brandColor,
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(height: MediaQuery.of(context).padding.top),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: 72,
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomBaseTextWidget(
                          title: AppConstants.profileTitle.tr,
                          titleColor: customColors.onBoardTitleColor,
                          fontSize: 24,
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(width: 8),
                            NehoCustomGlassEffectButton(
                              onTap: () {
                                Get.toNamed(RoutesConstants.qrScreen);
                              },
                              imagePath: ImageConstants.scanQrIcon,
                            ),
                            SizedBox(width: 8),
                            NehoCustomGlassEffectButton(
                              onTap: () {
                                Get.toNamed(RoutesConstants.settingScreen);
                              },
                              imagePath: ImageConstants.settingIcon,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  controller.profileLoader.value
                      ? CommonProfileShimmer()
                      : Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              ProfileScreenHeaderWidget(
                                userDataModel:
                                    controller.userProfileModel.value,
                              ),
                              SizedBox(height: 16),
                              controller.userProfileModel.value.verifiedStatus != null && controller.userProfileModel.value.verifiedStatus!.startsWith("process") ? Container(
                                width: double.infinity,
                                height: 56,
                                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(Radius.circular(16)),
                                  color: customColors.blueColor,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SvgPicture.asset(
                                      ImageConstants.verifyIcon,
                                      // colorFilter: ColorFilter.mode(customColors.onBoardTitleColor!, BlendMode.srcIn),
                                    ),
                                    SizedBox(width: 10),
                                    Expanded(
                                      child: CustomBaseTextWidget(
                                        title: AppConstants.verificationProgressText.tr,
                                        titleColor: customColors.brandColor,
                                        fontSize: 16,
                                        fontFamily: FontConstant.archivoMedium,
                                      ),
                                    ),
                                  ],
                                ),
                              ) :GetVerifyBadgeWidget(
                                userDataModel:
                                    controller.userProfileModel.value,
                                onTab: () {
                                  ProfileBottomSheet.showNehoChatHomeGlassBottomSheet(
                                    context: context,
                                    height: 436,
                                    closeHide: true,
                                    child: Column(
                                      children: [
                                        SizedBox(height: 16),
                                        SizedBox(
                                          height: 90,
                                          width: 75,
                                          child: SvgPicture.asset(
                                            ImageConstants.verifyHeartIcon,
                                          ),
                                        ),
                                        SizedBox(height: 24),
                                        CustomBaseTextWidget(
                                          title: AppConstants
                                              .verifyProfileTitle
                                              .tr,
                                          titleColor:
                                              customColors.onBoardTitleColor,
                                          fontFamily:
                                              FontConstant.archivoSemiBold,
                                          fontSize: 24,
                                        ),
                                        SizedBox(height: 4),
                                        CustomBaseTextWidget(
                                          title:
                                              AppConstants.verifyProfileDes.tr,
                                          titleColor: customColors
                                              .customTextFieldBorderColor,
                                          fontFamily:
                                              FontConstant.archivoRegular,
                                          titleTextAlign: TextAlign.center,
                                          fontSize: 16,
                                        ),
                                        SizedBox(height: 32),

                                        NehoCustomButton(
                                          onCustomButtonTap: () async {
                                            Get.back();
                                            await controller.pickProfile(
                                              context: context,
                                            );
                                          },
                                          buttonText:
                                              AppConstants.continueText.tr,
                                          titleColor: customColors.brandColor,
                                          isPrimary: true,
                                        ),
                                        SizedBox(height: 16),
                                        NehoCustomButton(
                                          onCustomButtonTap: () {
                                            Get.back();
                                          },
                                          buttonText:
                                              AppConstants.mayBeLaterText.tr,
                                          titleColor:
                                              customColors.onBoardTitleColor,
                                          secondary: true,
                                          isPrimary: false,
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                              SizedBox(height: 16),
                              CosmicBoostComplimentCountRowWidget(
                                userDataModel:
                                    controller.userProfileModel.value,
                              ),
                              SizedBox(height: 16),
                              PlanDetailWidget(
                                userDataModel:
                                    controller.userProfileModel.value,
                              ),
                              SizedBox(height: 16),
                              CompatibilityCompareProfileWidget(
                                userDataModel:
                                    controller.userProfileModel.value,
                              ),
                              SizedBox(height: 16),
                              StreakProfileWidget(
                                userDataModel:
                                    controller.userProfileModel.value,
                                week: controller.week,
                              ),
                              SizedBox(height: 80),
                            ],
                          ),
                        ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class NehoPrimaryButtonSmall extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  final bool loading;

  final bool isSecondary;

  const NehoPrimaryButtonSmall({
    super.key,
    required this.text,
    this.onTap,
    this.loading = false,
    this.isSecondary = false, // default is primary
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return GestureDetector(
      onTap: loading ? null : onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSecondary
              ? customColors
                    .customTextFieldBorderColor // secondary fill
              : customColors.onBoardTitleColor, // primary fill
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            width: isSecondary ? 1.5 : 0,
            color: isSecondary
                ? customColors.customTextFieldBorderColor ?? Color(0xFFE7E7E6)
                : Colors.transparent,
          ),
        ),
        child: Center(
          child: loading
              ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : CustomBaseTextWidget(
                  title: text,
                  titleColor: isSecondary
                      ? customColors.onBoardTitleColor
                      : customColors.brandColor,
                  fontSize: 14,
                  fontFamily: FontConstant.archivoMedium,
                ),
        ),
      ),
    );
  }
}
