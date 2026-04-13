import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/models/responses/daily_cosmic_tip_model.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';

class CosmicTodayTipWidget extends StatelessWidget {

  final CosmicTip cosmicTip;

  const CosmicTodayTipWidget({super.key, required this.cosmicTip});

  @override
  Widget build(BuildContext context) {
    return cosmicTip.insight != null &&
        cosmicTip
            .insight!
            .isNotEmpty
        ? Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          borderRadius:
          BorderRadiusGeometry.all(
            Radius.circular(16),
          ),
        ),
        image: DecorationImage(
          image: AssetImage(
            ImageConstants
                .dailyCosmicTipHeaderBg,
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        mainAxisAlignment:
        MainAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomBaseTextWidget(
                title: AppConstants
                    .cosmicTipOfDayText
                    .tr,
                fontSize: 20.0,
                fontFamily:
                FontConstant.archivoSemiBold,
                titleColor:
                Colors.black,
                // customColors.onBoardTitleColor,
              ),
              CustomBaseTextWidget(
                title: DateFormat("dd MMM yyyy").format(DateFormat("yyyy-MM-dd").parse(cosmicTip.date!)),
                fontSize: 12.0,
                fontFamily:
                FontConstant.archivoRegular,
                titleColor:
                Colors.black,
                // customColors.onBoardTitleColor,
              ),
            ],
          ),
          SizedBox(
            height: 16,
          ),
          CustomBaseTextWidget(
            title: cosmicTip.insight,
            fontSize: 16.0,
            fontFamily:
            FontConstant.archivoRegular,
            titleColor:
            Colors.black,
            // customColors.onBoardTitleColor,
          ),
        ],
      ),
    )
        : Container();
  }
}
