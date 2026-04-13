import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/setting_profile_flow_screens_dir/change_password_screens_dir/password_reset_success_section/password_reset_success_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

import '../../../../../infrastructure/commons/constants/app_routes.dart';
import '../../../../common_widgets/neho_custom_button.dart';

class PasswordResetSuccessScreen
    extends GetView<PasswordResetSuccessController> {
  const PasswordResetSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PasswordResetSuccessController>(
      init: PasswordResetSuccessController(
        authenticationAPIRepository: Get.find(),
      ),
      builder: (PasswordResetSuccessController controller) {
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
                                .passwordResetTitle
                                .tr,
                            titleColor: customColors.onBoardTitleColor,
                            fontSize: 32,
                            fontFamily: FontConstant.archivoBold,
                            titleTextAlign: TextAlign.center,
                          ),
                          SizedBox(height: 8),
                          CustomBaseTextWidget(
                            title: AppConstants
                                .passwordResetDes
                                .tr,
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
                        buttonText: AppConstants.backToLogin.tr,


                        onCustomButtonTap: () {
                          Get.toNamed(RoutesConstants.loginScreen);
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
