import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:neho_app/UI/common_widgets/gradient_box_border.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

class NehoCustomGlassEffectButton extends StatelessWidget {
  final double? width;
  final double? height;
  final String? imagePath;
  final VoidCallback onTap;
  final Color? iconColor;
  final double? borderRadius;

  const NehoCustomGlassEffectButton({
    super.key,
    required this.onTap,
    this.width,
    this.height,
    this.imagePath,
    this.iconColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final isLight =
        Theme.of(context).brightness == Brightness.light;
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    final double size = width ?? height ?? 40;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: size,
        height: size,
        child: GlassContainer.clearGlass(
          blur: 10,
          borderRadius: BorderRadius.circular(borderRadius ?? 12),
          borderWidth: 1.5,

          // NEW improved gradient
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: const [0.1, 0.8],
            colors: isLight
                ? [
                    Colors.black.withValues(alpha: 0.08),
                    Colors.black.withValues(alpha: 0.01),
                  ]
                : [
                    Colors.white.withValues(alpha: 0.08),
                    Colors.white.withValues(alpha: 0.01),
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
                    Colors.white.withValues(alpha: 0.08),
                    Colors.white.withValues(alpha: 0.01),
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
              imagePath ?? ImageConstants.navbarBackArrow,
              colorFilter: ColorFilter.mode(
                iconColor ?? customColors.onBoardTitleColor!,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class NehoCustomGlassContainer extends StatelessWidget {
  final double? width;
  final double? height;
  final String? containerText;
  final Color? containerTextColor;
  final Widget? child;
  final double? borderRadius;
  final EdgeInsetsGeometry? glassPadding;
  final VoidCallback? onTap;
  final bool? matching;

  const NehoCustomGlassContainer({
    super.key,
    this.onTap,
    this.width,
    this.height,
    this.containerText,
    this.child,
    this.borderRadius,
    this.glassPadding,
    this.containerTextColor,
    this.matching,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius ?? 12),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: width,
          height: height,
          padding:
              glassPadding ??
              const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              stops: matching != null && matching!
                  ? const [0.1, 0.4, 0.6, 0.8, 1]
                  : const [0.1, 0.2, 0.3, 0.4, 0.5],
              colors: matching != null && matching!
                  ? [
                      customColors.customTextFieldActiveBorderColor!.withValues(
                        alpha: 0.3,
                      ),
                      customColors.customTextFieldActiveBorderColor!.withValues(
                        alpha: 0.35,
                      ),
                      customColors.customTextFieldActiveBorderColor!.withValues(
                        alpha: 0.3,
                      ),
                      customColors.customTextFieldActiveBorderColor!.withValues(
                        alpha: 0.35,
                      ),
                      customColors.customTextFieldActiveBorderColor!.withValues(
                        alpha: 0.3,
                      ),
                    ]
                  : [
                      customColors.onBoardTitleColor!.withValues(alpha: 0.1),
                      customColors.onBoardTitleColor!.withValues(alpha: 0.05),
                      customColors.onBoardTitleColor!.withValues(alpha: 0.01),
                      customColors.onBoardTitleColor!.withValues(alpha: 0.005),
                      Colors.transparent,
                    ],
            ),
            borderRadius: BorderRadius.circular(12),
            border: GradientBoxBorder(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomCenter,
                colors:
                    Theme.of(context).brightness ==
                        Brightness.light
                    ? [
                        Colors.white.withValues(alpha: 0.7),
                        Colors.white.withValues(alpha: 0.7),
                        Colors.white.withValues(alpha: 0.6),
                        Colors.white.withValues(alpha: 0.3),
                        Colors.white.withValues(alpha: 0.5),
                      ]
                    : [
                        Colors.white.withValues(alpha: 0.4),
                        Colors.white.withValues(alpha: 0.2),
                        Colors.white.withValues(alpha: 0.1),
                        Colors.white.withValues(alpha: 0.05),
                        Colors.white.withValues(alpha: 0.01),
                      ],
              ),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: customColors.onBoardTitleColor!.withValues(alpha: 0.04),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child:
              child ??
              CustomBaseTextWidget(
                title: containerText ?? "",
                titleColor:
                    containerTextColor ?? customColors.onBoardTitleColor,
                fontSize: 14,
                fontFamily: FontConstant.archivoMedium,
              ),
        ),
      ),
    );
  }
}

class NehoCustomGlassEffectButton2 extends StatelessWidget {
  final double? width;
  final double? height;
  final double? padding;
  final String? imagePath;
  final VoidCallback onTap;
  final Color? iconColor;

  const NehoCustomGlassEffectButton2({
    super.key,
    required this.onTap,
    this.width,
    this.height,
    this.padding,
    this.imagePath,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final isLight =
        Theme.of(context).brightness == Brightness.light;
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    final double size = width ?? height ?? 40;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: size,
        height: size,
        child: GlassContainer.clearGlass(
          blur: 10,
          borderRadius: BorderRadius.circular(8),
          borderWidth: 1.0,

          // NEW improved gradient
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: const [0.1, 0.8],
            colors: isLight
                ? [
                    Colors.white.withValues(alpha: 0.3),
                    Colors.white.withValues(alpha: 0.5),
                  ]
                : [
                    Colors.white.withValues(alpha: 0.08),
                    Colors.white.withValues(alpha: 0.01),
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
                    Colors.white.withValues(alpha: 0.4),
                    Colors.white.withValues(alpha: 0.3),
                    Colors.white.withValues(alpha: 0.1),
                    Colors.white.withValues(alpha: 0.05),
                    Colors.white.withValues(alpha: 0.05),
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
              imagePath ?? ImageConstants.navbarBackArrow,
              colorFilter: ColorFilter.mode(
                iconColor ?? customColors.onBoardTitleColor!,
                BlendMode.srcIn,
              ),
            ).paddingAll(padding??2),
          ),
        ),
      ),
    );
  }
}


class NehoCustomGlassEffectButton3 extends StatelessWidget {
  final double? width;
  final double? height;
  final double? padding;
  final String? imagePath;
  final VoidCallback onTap;
  final Color? iconColor;

  const NehoCustomGlassEffectButton3({
    super.key,
    required this.onTap,
    this.width,
    this.height,
    this.padding,
    this.imagePath,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final isLight =
        Theme.of(context).brightness == Brightness.light;
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    final double size = width ?? height ?? 40;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: size,
        height: size,
        child: GlassContainer.clearGlass(
          blur: 10,
          borderRadius: BorderRadius.circular(8),
          borderWidth: 1.0,

          // NEW improved gradient
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: const [0.1, 0.8],
            colors: isLight
                ? [
                    Color(0xFFF7F7F7),
                    Colors.white.withValues(alpha:0.5),
                    Color(0xFF333333),
                  ]
                : [
                    Colors.white.withValues(alpha: 0.08),
                    Colors.white.withValues(alpha: 0.01),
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
                    Colors.white.withValues(alpha: 0.4),
                    Colors.white.withValues(alpha: 0.3),
                    Colors.white.withValues(alpha: 0.1),
                    Colors.white.withValues(alpha: 0.05),
                    Colors.white.withValues(alpha: 0.05),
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
              imagePath ?? ImageConstants.navbarBackArrow,
              colorFilter: ColorFilter.mode(
                iconColor ?? customColors.onBoardTitleColor!,
                BlendMode.srcIn,
              ),
            ).paddingAll(padding??2),
          ),
        ),
      ),
    );
  }
}
class NehoCustomGlassEffectButtonProfile extends StatelessWidget {
  final double? width;
  final double? height;
  final double? padding;
  final String? imagePath;
  final VoidCallback onTap;
  final Color? iconColor;

  const NehoCustomGlassEffectButtonProfile({
    super.key,
    required this.onTap,
    this.width,
    this.height,
    this.padding,
    this.imagePath,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final isLight =
        Theme.of(context).brightness == Brightness.light;
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    final double size = width ?? height ?? 48;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: size,
        height: size,
        child: GlassContainer.clearGlass(
          blur: 10,
          borderRadius: BorderRadius.circular(16),
          borderWidth: 1.5,

          // NEW improved gradient
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: const [0.1, 0.5],
            colors: isLight
                ? [
              Colors.black.withValues(alpha: 0.05),
              // Colors.black.withValues(alpha: 0.3),
              Colors.white.withValues(alpha: 0.15),
            ]
                : [
              Colors.black.withValues(alpha: 0.03),
              // Colors.black.withValues(alpha: 0.3),
              Colors.white.withValues(alpha: 0.01),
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
              Colors.white.withValues(alpha: 1.5),
              Colors.white.withValues(alpha: 0.5),
              Colors.white.withValues(alpha: 0.5),
              Colors.white.withValues(alpha: 0.5),
              Colors.white.withValues(alpha: 0.005),
              // Colors.white.withValues(alpha: 0.3),
              Colors.white.withValues(alpha: 0.5),
              Colors.white.withValues(alpha: 0.8),

            ]
                : [
              Colors.white.withValues(alpha: 0.4),
              Colors.white.withValues(alpha: 0.08),
              Colors.black.withValues(alpha: 0.005),
              // Colors.white.withValues(alpha: 0.08),
              Colors.white.withValues(alpha: 0.4),
            ],
          ),

          child: Center(
            child: SvgPicture.asset(
              imagePath ?? ImageConstants.navbarBackArrow,
              colorFilter: ColorFilter.mode(
                iconColor ?? customColors.onBoardTitleColor!,
                BlendMode.srcIn,
              ),
            ).paddingAll(padding??2),
          ),
        ),
      ),
    );
  }
}