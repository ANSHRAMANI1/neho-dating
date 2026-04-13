import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/profile_screen_dir/profile_screen_controller.dart';
import 'package:neho_app/UI/screens/profile_screen_dir/profile_verify_reject_section/profile_verify_reject_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

import '../../../../../infrastructure/commons/constants/app_routes.dart';


class ProfileVerifyRejectScreen
    extends GetView<ProfileVerifyRejectController> {
  const ProfileVerifyRejectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileVerifyRejectController>(
      init: ProfileVerifyRejectController(
        authenticationAPIRepository: Get.find(),
      ),
      builder: (ProfileVerifyRejectController controller) {
        final profileController=Get.find<ProfileScreenController>();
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
                      SvgPicture.asset(ImageConstants.rejectIcon),
                      SizedBox(height: 8),
                      Column(
                        children: [
                          CustomBaseTextWidget(
                            title: AppConstants
                                .profileVerifyRejectTitle
                                .tr,
                            titleColor: customColors.onBoardTitleColor,
                            fontSize: 32,
                            fontFamily: FontConstant.archivoBold,
                            titleTextAlign: TextAlign.center,
                          ).paddingSymmetric(horizontal: 30),
                          SizedBox(height: 8),
                          CustomBaseTextWidget(
                            title: AppConstants
                                .profileVerifyRejectDes
                                .tr,
                            titleColor: customColors.onBoardDescColor,
                            fontSize: 18,
                            fontFamily: FontConstant.archivoRegular,
                            titleTextAlign: TextAlign.center,
                          ).paddingSymmetric(horizontal: 10),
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
                          ImageConstants.rejectVerifyProfileBg,
                          width: MediaQuery.of(context).size.width,
                          fit: BoxFit.cover,
                        ),
                      ),Row(
                        children: [
                          Expanded(
                            child: NehoCustomButton(
                              buttonText: AppConstants.back.tr,


                              onCustomButtonTap: () {
                                Get.offAllNamed(RoutesConstants.homeNavigationScreen, arguments: {"index": 4});

                              },
                          titleColor: customColors.primaryButtonBgColor,color: customColors.toggleColor,isPrimary: true,
                            )
                          ),  SizedBox(width: 8,),  Expanded(
                            child: NehoCustomButton(
                              buttonText: AppConstants.againUploadText.tr,


                              onCustomButtonTap: () {
                                Get.back();profileController.pickProfile(context: context);

                              },
                              isPrimary: true,
                            )
                          ),
                        ],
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
