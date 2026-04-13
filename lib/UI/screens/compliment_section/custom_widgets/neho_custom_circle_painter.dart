import 'dart:math';

import 'package:flutter/material.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';

class NehoCustomCirclePainter extends StatelessWidget {
  final int value; // 0 to 5
  final int maxValue;

  const NehoCustomCirclePainter({
    super.key,
    required this.value,
    this.maxValue = 5,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return SizedBox(
      width: 40,
      height: 40,
      child: CustomPaint(
        painter: _CirclePainter(
          progress: value / maxValue,
          inActiveColor: customColors.onBoardDescColor!,
          activeColor: customColors.onBoardTitleColor!,
        ),
        child: Center(
          child: CustomBaseTextWidget(
            title: value.toString(),
            titleColor: customColors.onBoardTitleColor,
            fontSize: 20,
            fontFamily: FontConstant.archivoSemiBold,
          ),
        ),
      ),
    );
  }
}

class _CirclePainter extends CustomPainter {
  final double progress;
  final Color inActiveColor;
  final Color activeColor;

  _CirclePainter({
    required this.progress,
    required this.inActiveColor,
    required this.activeColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2;

    const strokeWidth = 4.0;
    const startAngle = -pi / 2;

    final backgroundPaint = Paint()
      ..color = inActiveColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final progressPaint = Paint()
      ..color = activeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Background circle
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      0,
      2 * pi,
      false,
      backgroundPaint,
    );

    // Progress arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      2 * pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
