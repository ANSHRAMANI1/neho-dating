import 'package:neho_app/Infrastructure/Commons/Constants/app_constants.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/color_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class NoInternetScreen extends StatelessWidget {
  const NoInternetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.backgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
                width: double.infinity,
                child: SvgPicture.asset(
                  "",
                  fit: BoxFit.fill,
                )),
            const SizedBox(height: 101),
            CustomBaseTextWidget(
                title: AppConstants.lostConnection.tr,
                titleColor: ColorConstants.primaryTextColor,
                fontSize: 24,
                fontWeight: FontWeight.w700,
                fontFamily: FontConstant.archivoBold),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CustomBaseTextWidget(
                  title: AppConstants.checkInternetDesc.tr,
                  titleTextAlign: TextAlign.center,
                  titleColor: ColorConstants.secondaryTextColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  fontFamily: FontConstant.archivoRegular)),
               const SizedBox(height: 61),
            /*Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CommonButton(title:AppConstants.tryAgain.tr, onTap: () {
              },),
            ),*/
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
