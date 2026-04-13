import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'profile_verify_success_controller.dart';

class ProfileVerifySuccessScreen
    extends GetView<ProfileVerifySuccessController> {
  const ProfileVerifySuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileVerifySuccessController>(
      init: ProfileVerifySuccessController(
        authenticationAPIRepository: Get.find(),
      ),
      builder: (ProfileVerifySuccessController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return Scaffold(
          body: Container(
            height: double.infinity,
            width: double.infinity,
            color: customColors.loginUpperBgColor,
            child: Column(
              children: [
                SizedBox(height: MediaQuery.of(context).padding.top),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 32,
                    horizontal: 16,
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 40),
                      SvgPicture.asset(ImageConstants.checkIcon),
                      SizedBox(height: 8),
                      Column(
                        children: [
                          CustomBaseTextWidget(
                            title: AppConstants
                                .profileVerifySuccessTitle
                                .tr,
                            titleColor: customColors.onBoardTitleColor,
                            fontSize: 32,
                            fontFamily: FontConstant.archivoBold,
                            titleTextAlign: TextAlign.center,
                          ).paddingSymmetric(horizontal: 30),
                          SizedBox(height: 8),
                          CustomBaseTextWidget(
                            title: AppConstants
                                .profileVerifySuccessDes
                                .tr,
                            titleColor: customColors.onBoardDescColor,
                            fontSize: 18,
                            fontFamily: FontConstant.archivoRegular,
                            titleTextAlign: TextAlign.center,
                          ).paddingSymmetric(horizontal: 20),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Stack(alignment: Alignment.bottomCenter,
                    children: [
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Image.asset(
                          ImageConstants.resetPasswordBg,
                          width: MediaQuery.of(context).size.width,
                          fit: BoxFit.cover,
                        ),
                      ),NehoCustomButton(
                        buttonText: AppConstants.gotItText.tr,


                        onCustomButtonTap: () {
                          Get.offAllNamed(RoutesConstants.homeNavigationScreen, arguments: {"index": 4});
                          // Get.toNamed(RoutesConstants.loginScreen);
                          // controller.callUpdateProfileAPI(context: context, updateProfileRequestModel: {"interests":controller.selectedHobbiesIndex});

                        },
                        isPrimary: true,
                      ).paddingSymmetric(horizontal: 16, vertical: 62),
                    ],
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
