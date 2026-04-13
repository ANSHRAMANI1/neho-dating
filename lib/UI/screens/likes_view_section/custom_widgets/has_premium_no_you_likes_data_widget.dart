import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/screens/home_navigation_section/home_navigation_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:get/get.dart';

class HasPremiumNoYouLikesDataWidget extends StatelessWidget {
  const HasPremiumNoYouLikesDataWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return Center(
      child: Column(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(ImageConstants.noLikesSentIcon),
                SizedBox(height: 8),
                Column(
                  children: [
                    CustomBaseTextWidget(
                      title: AppConstants.noLikesSentTitleText.tr,
                      titleColor: customColors.onBoardTitleColor,
                      titleTextAlign: TextAlign.center,
                      fontSize: 24,
                      fontFamily: FontConstant.archivoSemiBold,
                    ),
                    SizedBox(height: 2),
                    CustomBaseTextWidget(
                      title: AppConstants.noLikesSentDescText.tr,
                      titleColor: customColors.onBoardDescColor,
                      titleTextAlign: TextAlign.center,
                      fontSize: 16,
                      fontFamily: FontConstant.archivoRegular,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Column(
              children: [
                NehoCustomButton(
                  isPrimary: true,
                  buttonText: AppConstants.browseProfiles.tr,
                  onCustomButtonTap: () {
                    HomeNavigationController homeNavigationController = Get.put(
                      HomeNavigationController(
                        authenticationAPIRepository: Get.find(),
                      ),
                    );
                    homeNavigationController.currentBottomIndex.value = 2;
                    homeNavigationController.update();
                  },
                ),
                SizedBox(height: 8),
                NehoCustomButton(
                  secondary: true,
                  buttonText: AppConstants.improveMyProfileText.tr,
                  onCustomButtonTap: () {
                    HomeNavigationController homeNavigationController = Get.put(
                      HomeNavigationController(
                        authenticationAPIRepository: Get.find(),
                      ),
                    );
                    homeNavigationController.currentBottomIndex.value = 4;
                    homeNavigationController.update();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
