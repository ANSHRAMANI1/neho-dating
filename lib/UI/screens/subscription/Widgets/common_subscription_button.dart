import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

class CommonSubscriptionSRButton extends StatelessWidget {

  final String? logoPath;
  final Color? logoColor;
  final GestureTapCallback? onTap;
  const CommonSubscriptionSRButton({super.key,this.logoPath,this.logoColor,this.onTap});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final isLight =
        Theme.of(context).brightness == Brightness.light;

    return GestureDetector(
      onTap: onTap ?? (){

      },
      child: SizedBox(
        width: 40,
        height: 40,
        child: GlassContainer.clearGlass(
          blur: 10,
          borderRadius: BorderRadius.circular(12),
          borderWidth: 1.5,

          // NEW improved gradient
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: const [0.1, 0.8],
            colors: isLight
                ? [
              Colors.white.withValues(alpha: 0.08),
              Colors.white,
            ]
                : [
              Colors.black.withValues(alpha: 0.08),
              Colors.black,
            ],
          ),

          borderColor: isLight
              ? Colors.white.withValues(alpha: 0.3)
              : Colors.black.withValues(alpha: 0.3),

          borderGradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isLight
                ? [
              Colors.white,
              Colors.white,
            ]
                : [
              Colors.white.withValues(alpha: 0.4),
              Colors.white.withValues(alpha: 0.08),
              Colors.black.withValues(alpha: 0.05),
              Colors.white.withValues(alpha: 0.08),
              Colors.white.withValues(alpha: 0.4),
            ],
          ),

          child: Center(
            child: SvgPicture.asset(
              logoPath ?? ImageConstants.navbarBackArrow,
              colorFilter: ColorFilter.mode(
                logoColor ?? customColors.onBoardTitleColor!,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
