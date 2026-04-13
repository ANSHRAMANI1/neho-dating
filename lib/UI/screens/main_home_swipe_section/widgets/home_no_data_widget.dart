import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:get/get.dart';

class HomeNoDataWidget extends StatelessWidget {

  final GestureTapCallback? onRefreshButtonTap;
  final GestureTapCallback? onAdjustButtonTap;

  const HomeNoDataWidget({super.key, this.onRefreshButtonTap, this.onAdjustButtonTap});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(ImageConstants.noUserFound),
                SizedBox(height: 8),
                CustomBaseTextWidget(
                  title:
                  AppConstants.nobodyAroundTitleText.tr,
                  fontSize: 24,
                  titleColor: customColors.onBoardTitleColor,
                  fontFamily: FontConstant.archivoSemiBold,
                ),
                SizedBox(height: 8),
                CustomBaseTextWidget(
                  title: AppConstants.nobodyAroundDescText.tr,
                  fontSize: 16,
                  titleColor: customColors.onBoardDescColor,
                  fontFamily: FontConstant.archivoRegular,
                  titleTextAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          Column(
            children: [
              NehoCustomButton(
                buttonText: AppConstants.adjustFiltersText.tr,
                isPrimary: true,
                onCustomButtonTap: onAdjustButtonTap,
              ),
              SizedBox(height: 12),
              NehoCustomButton(
                buttonText: AppConstants.refreshText.tr,
                secondary: true,
                onCustomButtonTap: onRefreshButtonTap,
              ),
            ],
          ),
          SizedBox(height: 80),
        ],
      ),
    );
  }
}
