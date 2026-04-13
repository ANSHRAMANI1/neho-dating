import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

class OtherUserBottomButton extends StatelessWidget {
  final bool visibleBool;
  final bool showCosmicCompliment;
  final GestureTapCallback? onRejectButtonTap;
  final GestureTapCallback? onAcceptButtonTap;
  final GestureTapCallback? onCosmicButtonTap;
  final GestureTapCallback? onComplimentButtonTap;

  const OtherUserBottomButton({
    super.key,
    required this.visibleBool,
    required this.showCosmicCompliment,
    this.onRejectButtonTap,
    this.onAcceptButtonTap,
    this.onCosmicButtonTap,
    this.onComplimentButtonTap,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return Visibility(
      visible: visibleBool,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: 80,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                customColors.toggleColor!,
                customColors.toggleColor!.withValues(alpha: 0.1),
              ],
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if(showCosmicCompliment)
              CustomInkWell(
                  onTap: onComplimentButtonTap,
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: ShapeDecoration(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.all(Radius.circular(16)),
                      ),
                      color: customColors.onBoardTitleColor,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: SvgPicture.asset(
                        ImageConstants.homeComplimentIcon,
                        colorFilter: ColorFilter.mode(
                          customColors.toggleColor!,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ),
              if(showCosmicCompliment)
              SizedBox(width: 16),
              CustomInkWell(
                onTap: onRejectButtonTap,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.all(
                        Radius.circular(16),
                      ),
                    ),
                    color: Color(0XFFFEF2F2),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: SvgPicture.asset(ImageConstants.homeRejectIcon),
                  ),
                ),
              ),
              SizedBox(width: 16),
              CustomInkWell(
                onTap: onAcceptButtonTap,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.all(
                        Radius.circular(16),
                      ),
                    ),
                    color: Color(0XFFF0FDF4),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: SvgPicture.asset(ImageConstants.homeAcceptIcon),
                  ),
                ),
              ),
              if(showCosmicCompliment)
              SizedBox(width: 16),
              if(showCosmicCompliment)
              CustomInkWell(
                onTap: onCosmicButtonTap,
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.all(Radius.circular(16)),
                    ),
                    color: customColors.onBoardTitleColor,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: SvgPicture.asset(
                      ImageConstants.homeBoostIcon,
                      colorFilter: ColorFilter.mode(
                        customColors.toggleColor!,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
