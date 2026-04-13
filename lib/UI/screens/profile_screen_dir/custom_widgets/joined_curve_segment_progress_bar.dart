import 'package:flutter/material.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';

class JoinedCurveSegmentProgressBar extends StatelessWidget {
  final double progress; // 0.0 → 1.0
  final int segments;

  const JoinedCurveSegmentProgressBar({
    super.key,
    required this.progress,
    this.segments = 50,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    const segmentWidth = 4.0;
    const segmentHeight = 30.0;
    const spacing = 1.0;
    const curveWidth = 3.0;

    return Stack(
      children: [
        Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            _LeftCurve(width: curveWidth, height: segmentHeight, color: customColors.customTextFieldBorderColor!),
            SizedBox(
              width: 1,
            ),
            ...List.generate(segments, (index) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: spacing / 2),
                width: segmentWidth,
                height: segmentHeight,
                decoration: BoxDecoration(
                  color: customColors.customTextFieldBorderColor,
                  borderRadius: BorderRadius.circular(30),
                ),
              );
            }),
            SizedBox(
              width: 1,
            ),
            _RightCurve(width: curveWidth, height: segmentHeight, color: customColors.customTextFieldBorderColor!),
          ],
        ),
        ClipRect(
          child: Align(
            alignment: Alignment.centerLeft,
            widthFactor: progress,
            child: ShaderMask(
              shaderCallback: (bounds) {
                return const LinearGradient(
                  colors: [
                    Color(0xFFF7BCFF),
                    Color(0xFFCC4CFF),
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height));
              },
              blendMode: BlendMode.srcIn,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const _LeftCurve(width: curveWidth, height: segmentHeight, color: Colors.white),
                  SizedBox(
                    width: 1,
                  ),
                  ...List.generate(segments, (index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: spacing / 2),
                      width: segmentWidth,
                      height: segmentHeight,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                    );
                  }),
                  SizedBox(
                    width: 1,
                  ),
                  const _RightCurve(width: curveWidth, height: segmentHeight, color: Colors.white),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ----------------------------------------------------------------------
// LEFT CURVE SHAPE
// ----------------------------------------------------------------------
class _LeftCurve extends StatelessWidget {
  final double width;
  final double height;
  final Color color;

  const _LeftCurve({required this.width, required this.height, required this.color});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _LeftCurvePainter(color),
      child: SizedBox(width: width, height: height),
    );
  }
}

class _LeftCurvePainter extends CustomPainter {
  final Color color;

  _LeftCurvePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;

    final path = Path();
    path.moveTo(size.width, 0);
    path.quadraticBezierTo(0, size.height * 0.15, 0, size.height * 0.30);
    path.lineTo(0, size.height * 0.70);
    path.quadraticBezierTo(0, size.height * 0.85, size.width, size.height);
    path.lineTo(size.width, 0);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_) => false;
}

// ----------------------------------------------------------------------
// RIGHT CURVE (MIRRORED)
// ----------------------------------------------------------------------
class _RightCurve extends StatelessWidget {
  final double width;
  final double height;
  final Color color;

  const _RightCurve({required this.width, required this.height, required this.color});

  @override
  Widget build(BuildContext context) {
    return Transform.flip(
      flipX: true,
      child: CustomPaint(
        painter: _LeftCurvePainter(color),
        child: SizedBox(width: width, height: height),
      ),
    );
  }
}
