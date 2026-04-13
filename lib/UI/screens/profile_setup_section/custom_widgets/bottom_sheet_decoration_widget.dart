import 'package:flutter/material.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';

class BottomSheetDecorationWidget extends StatelessWidget {
  final double height;
  final Widget child;

  const BottomSheetDecorationWidget({super.key, required this.child, required this.height});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return GlassContainer(
      height: height,
      width: MediaQuery.of(context).size.width,
      gradient: LinearGradient(
        colors: [
          customColors.brandColor!.withValues(alpha: 0.6),
          customColors.brandColor!.withValues(alpha: 0.4),
          customColors.brandColor!.withValues(alpha: 0.2),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderGradient: LinearGradient(
        colors: [
          customColors.brandColor!.withValues(alpha: 0.4),
          customColors.brandColor!.withValues(alpha: 0.2),
          Colors.transparent,
          customColors.brandColor!.withValues(alpha: 0.4),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        stops: [0.0, 0.5, 0.6, 1.0],
      ),
      blur: 10.0,
      borderWidth: 1,
      shadowColor: Colors.transparent,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(16),
        topRight: Radius.circular(16),
      ),
      child: child,
    );
  }
}
