import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:get/get.dart';

class NoPremiumNoDataWidget extends StatelessWidget {
  final GestureTapCallback? onUpgradeButtonTap;

  const NoPremiumNoDataWidget({super.key, this.onUpgradeButtonTap});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(ImageConstants.noPremiumNoDataIcon),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomBaseTextWidget(
                title: AppConstants.noPremiumNoDataTitleText.tr,
                titleColor: customColors.onBoardTitleColor,
                titleTextAlign: TextAlign.center,
                fontSize: 24,
                fontFamily: FontConstant.archivoSemiBold,
              ),
              SizedBox(height: 2),
              CustomBaseTextWidget(
                title: AppConstants.noPremiumNoDataDescText.tr,
                titleColor: customColors.onBoardDescColor,
                titleTextAlign: TextAlign.center,
                fontSize: 16,
                fontFamily: FontConstant.archivoRegular,
              ),
            ],
          ),
          SizedBox(height: 24),
          NehoCustomButton(
            isPrimary: true,
            buttonText: AppConstants.upgradeToSeeMoreText.tr,
            onCustomButtonTap: onUpgradeButtonTap,
          ),
        ],
      ),
    );
  }
}
