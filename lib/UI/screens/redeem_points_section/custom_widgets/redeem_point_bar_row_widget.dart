import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/models/responses/admit_rewards_points_model.dart';

class RedeemPointBarRowWidget extends StatelessWidget {
  final int pointCount;
  final RewardDataModel rewardDataModel;
  final GestureTapCallback? onRewardClaimTap;

  const RedeemPointBarRowWidget({
    super.key,
    required this.pointCount,
    required this.rewardDataModel,
    required this.onRewardClaimTap,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: NehoCustomGlassContainer(
        width: double.infinity,
        glassPadding: const EdgeInsets.all(16),
        borderRadius: 16,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NehoCustomGlassEffectButton2(
                  width: 44,
                  height: 44,
                  imagePath: ImageConstants.energyIcon,
                  iconColor: customColors.purpuleColor,
                  onTap: () {},
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomBaseTextWidget(
                        title: rewardDataModel.title,
                        fontSize: 16,
                        fontFamily: FontConstant.archivoMedium,
                        titleColor: customColors.onBoardTitleColor,
                        maxLine: 1,
                        textOverflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 2),
                      CustomBaseTextWidget(
                        title: rewardDataModel.body,
                        fontSize: 14,
                        fontFamily: FontConstant.archivoRegular,
                        titleColor: customColors.onBoardDescColor,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8),
                rewardDataModel.isDeducted != null &&
                        (rewardDataModel.isDeducted!)
                    ? Container(
                        width: 36,
                        height: 36,
                        padding: const EdgeInsets.all(8),
                        decoration: ShapeDecoration(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.all(
                              Radius.circular(8),
                            ),
                          ),
                          color: customColors.successColor,
                        ),
                        child: SvgPicture.asset(
                          ImageConstants.completeCheckIcon,
                          colorFilter: ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                      )
                    : pointCount >= rewardDataModel.maxCount!
                    ? CustomInkWell(
                        onTap: onRewardClaimTap,
                        child: Container(
                          width: 36,
                          height: 36,
                          padding: const EdgeInsets.all(8),
                          decoration: ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.all(
                                Radius.circular(8),
                              ),
                            ),
                            color: customColors.onBoardTitleColor,
                          ),
                          child: SvgPicture.asset(
                            ImageConstants.addImageIcon,
                            colorFilter: ColorFilter.mode(
                              customColors.toggleColor!,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      )
                    : Container(
                        width: 36,
                        height: 36,
                        padding: const EdgeInsets.all(8),
                        decoration: ShapeDecoration(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.all(
                              Radius.circular(8),
                            ),
                          ),
                          color: customColors.customTextFieldBorderColor,
                        ),
                        child: SvgPicture.asset(
                          ImageConstants.passwordIcon,
                          colorFilter: ColorFilter.mode(
                            Color(0XFFB0B0B0),
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: MediaQuery.of(context).size.width - 140,
                  height: 16,
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(8.0)),
                    ),
                    color: Color(0XFFFEF3FF),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedContainer(
                        duration: Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        height: 16,
                        width:
                            ((MediaQuery.of(context).size.width - 140) *
                                ((pointCount >= rewardDataModel.maxCount!)
                                    ? rewardDataModel.maxCount!
                                    : pointCount)) /
                            rewardDataModel.maxCount!,
                        decoration: ShapeDecoration(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(8)),
                          ),
                          gradient: LinearGradient(
                            colors: [Color(0XFFF7A3FF), Color(0XFFEB4CFF)],
                          ),
                        ),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: SvgPicture.asset(
                              ImageConstants.progressStarIcon,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                CustomBaseTextWidget(
                  title:
                      "${(pointCount > rewardDataModel.maxCount!) ? rewardDataModel.maxCount : pointCount}/${rewardDataModel.maxCount}",
                  fontSize: 14,
                  fontFamily: FontConstant.archivoMedium,
                  titleColor: customColors.onBoardTitleColor,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
