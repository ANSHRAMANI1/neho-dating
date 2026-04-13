import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/onboarding_section/reset_password_success_section/reset_password_success_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

class ResetPasswordSuccessScreen
    extends GetView<ResetPasswordSuccessController> {
  const ResetPasswordSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ResetPasswordSuccessController>(
      init: ResetPasswordSuccessController(
        authenticationAPIRepository: Get.find(),
      ),
      builder: (ResetPasswordSuccessController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return Scaffold(
          backgroundColor : customColors.brandColor,
          body: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  Theme.of(context).brightness == Brightness.light
                      ? ImageConstants.noiseBgLight
                      : ImageConstants.noiseBgDark,
                ),
              ),
            ),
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
                      SvgPicture.asset(ImageConstants.checkIcon),
                      SizedBox(height: 8),
                      Column(
                        children: [
                          CustomBaseTextWidget(
                            title: AppConstants.resetPassSuccessTitleText.tr,
                            titleColor: customColors.onBoardTitleColor,
                            fontSize: 32,
                            fontFamily: FontConstant.archivoBold,
                            titleTextAlign: TextAlign.center,
                          ),
                          SizedBox(height: 8),
                          CustomBaseTextWidget(
                            title: AppConstants.resetPassSuccessDescText.tr,
                            titleColor: customColors.onBoardDescColor,
                            fontSize: 18,
                            fontFamily: FontConstant.archivoRegular,
                            titleTextAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Stack(
                    children: [
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Image.asset(
                          ImageConstants.resetPasswordBg,
                          width: MediaQuery.of(context).size.width,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 32.0,
                            horizontal: 16.0,
                          ),
                          child: NehoCustomButton(
                            buttonText: AppConstants.backToLoginText.tr,
                            isPrimary: true,
                            onCustomButtonTap: () {

                              Get.offAllNamed(RoutesConstants.loginScreen);
                            },
                          ),
                        ),
                      ),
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
