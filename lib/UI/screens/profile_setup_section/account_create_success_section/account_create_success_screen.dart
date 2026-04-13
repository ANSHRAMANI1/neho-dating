import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/profile_setup_section/account_create_success_section/account_create_success_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

class AccountCreateSuccessScreen
    extends GetView<AccountCreateSuccessController> {
  const AccountCreateSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    controller.getAndSaveProfileData(context);
    return GetBuilder<AccountCreateSuccessController>(
      init: AccountCreateSuccessController(
        authenticationAPIRepository: Get.find(),
      ),
      builder: (AccountCreateSuccessController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;

        return Material(
          child: Scaffold(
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
                        SvgPicture.asset(ImageConstants.checkIcon),
                        SizedBox(height: 8),
                        Column(
                          children: [
                            CustomBaseTextWidget(
                              title: AppConstants
                                  .profileSetupSuccessScreenTitleText
                                  .tr,
                              titleColor: customColors.onBoardTitleColor,
                              fontSize: 32,
                              fontFamily: FontConstant.archivoBold,
                              titleTextAlign: TextAlign.center,
                            ),
                            SizedBox(height: 8),
                            CustomBaseTextWidget(
                              title: AppConstants
                                  .profileSetupSuccessScreenDescText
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
