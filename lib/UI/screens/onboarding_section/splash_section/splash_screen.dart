
import 'package:neho_app/Infrastructure/Commons/Constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'splash_controller.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return GetBuilder<SplashController>(
      init: SplashController(authenticationAPIRepository: Get.find()),
      builder: (SplashController splashController) {
        splashController.showLocationToast(context : context);
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return Scaffold(
          body: Container(
            height: double.infinity,
            width: double.infinity,
            color: customColors.brandColor,
            child: Column(mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(child: SizedBox(width: 100,height: 100,child: Image.asset(ImageConstants.splashLogo))),

                CustomBaseTextWidget(fontFamily: FontConstant.archivoBold,
                title: AppConstants.appName.tr,fontSize: 32,titleColor: customColors.onBoardProfileColor??Colors.purpleAccent,)

              ],
            ),
          ),
        );
      },
    );
  }


}
