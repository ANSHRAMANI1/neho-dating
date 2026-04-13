import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';


class CommonFeaturesRow extends StatelessWidget {

  final String imagePath;
  final String title;
  final String subtitle;
  const CommonFeaturesRow({super.key,required this.imagePath,required this.title,required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SvgPicture.asset(
          height: 16,
          width: 16,
          imagePath,
        ).paddingOnly(top: 2),
        SizedBox(width: 8,),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomBaseTextWidget(
                title: title,
                fontSize: 14,
                fontFamily: FontConstant.archivoMedium,
                titleColor: customColors.onBoardTitleColor,
                textOverflow: TextOverflow.ellipsis,
                maxLine: 1,
              ),
              SizedBox(height: 4,),
              CustomBaseTextWidget(
                title: subtitle,
                fontSize: 10,
                fontFamily: FontConstant.archivoRegular,
                titleColor: customColors.onBoardDescColor,
                textOverflow: TextOverflow.ellipsis,
                maxLine: 1,
              ),
            ],
          ),
        ),
      ],
    ).paddingSymmetric(horizontal: 16,vertical: 8);
  }
}
