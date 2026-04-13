import 'dart:math';
import 'package:flutter/material.dart';

class AnimatedCircularProgressCircle extends StatefulWidget {
  final double percent;
  final int totalSegments;
  final Widget centerWidget;
  final double segmentGapRatio; // 0..1 -> fraction of slot used as gap (0.2 = 20% gap)
  final double thickness;
  final Color activeColor;
  final Color inactiveColor;
  final Duration duration;

  const AnimatedCircularProgressCircle({
    super.key,
    required this.percent,
    this.totalSegments = 100,
    required this.centerWidget,
    this.segmentGapRatio = 0.5,
    this.thickness = 15,
    this.activeColor = const Color(0xFF35B24A),
    this.inactiveColor = const Color(0xFFEAEAEA),
    this.duration = const Duration(milliseconds: 500),
  });

  @override
  State<AnimatedCircularProgressCircle> createState() =>
      _SegmentedCircleProgressState();
}

class _SegmentedCircleProgressState extends State<AnimatedCircularProgressCircle>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _controller =
    AnimationController(vsync: this, duration: widget.duration)..forward();
    _anim = CurvedAnimation(parent: _controller, curve: Curves.easeOut)
        .drive(Tween(begin: 0.0, end: widget.percent));
  }

  @override
  void didUpdateWidget(covariant AnimatedCircularProgressCircle oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.percent != widget.percent) {
      _controller
        ..value = 0
        ..forward();
      _anim = CurvedAnimation(parent: _controller, curve: Curves.easeOut)
          .drive(Tween(begin: 0.0, end: widget.percent));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Size of the circular area
    double circleSize = ((MediaQuery.of(context).size.width - 48) / 2) - 32;
    return AnimatedBuilder(
      animation: _anim,
      builder: (context, _) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomPaint(
              size:  Size(circleSize, circleSize),
              painter: _SegmentedPainter(
                percent: _anim.value,
                totalSegments: widget.totalSegments,
                gapRatio: widget.segmentGapRatio,
                thickness: widget.thickness,
                activeColor: widget.activeColor,
                inactiveColor: widget.inactiveColor,
              ),
              child: SizedBox(
                //width: ((MediaQuery.of(context).size.width - 48) / 2) - 40 ,
                //height: ((MediaQuery.of(context).size.width - 48) / 2) - 40,
                width: circleSize,
                height: circleSize,
                child: widget.centerWidget,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SegmentedPainter extends CustomPainter {
  final double percent; // 0..100
  final int totalSegments;
  final double gapRatio; // fraction of slot used as gap (0..1)
  final double thickness;
  final Color activeColor;
  final Color inactiveColor;

  _SegmentedPainter({
    required this.percent,
    required this.totalSegments,
    required this.gapRatio,
    required this.thickness,
    required this.activeColor,
    required this.inactiveColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // Radius: leave room for stroke thickness
    final radius = (min(size.width, size.height) / 2) - thickness;

    final rect = Rect.fromCircle(center: center, radius: radius);

    // Angle per segment in radians
    final totalAngle = 2 * pi;
    final anglePerSegment = totalAngle / totalSegments;

    // Sweep for active drawing (slot allocated minus gap part)
    // We reserve `gapRatio` of each slot as gap; draw `1 - gapRatio` of the slot.
    final sweepPerSegment = anglePerSegment * (1.0 - gapRatio);

    // segments that should be active
    final activeSegments = (totalSegments * (percent / 100)).floor();

    // Paint objects
    final activePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = thickness
      ..strokeCap = StrokeCap.butt
      ..color = activeColor;

    final inactivePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = thickness
      ..strokeCap = StrokeCap.butt
      ..color = inactiveColor;

    // Start from -90 degrees (top)
    double startAngle = -pi / 2;

    for (var i = 0; i < totalSegments; i++) {
      final paint = (i < activeSegments) ? activePaint : inactivePaint;

      // For the currently partially-active segment we could draw fractional sweep
      if (i == activeSegments && activeSegments < (totalSegments * (percent / 100))) {
        // fraction of the segment active (0..1)
        final fractional =
            (totalSegments * (percent / 100)) - activeSegments; // 0..1
        final sweep = sweepPerSegment * fractional;
        canvas.drawArc(rect, startAngle, sweep, false, activePaint);
      } else {
        canvas.drawArc(rect, startAngle, sweepPerSegment, false, paint);
      }

      // move to next slot: startAngle += anglePerSegment
      startAngle += anglePerSegment;
    }
  }

  @override
  bool shouldRepaint(covariant _SegmentedPainter old) {
    return old.percent != percent ||
        old.totalSegments != totalSegments ||
        old.gapRatio != gapRatio ||
        old.thickness != thickness ||
        old.activeColor != activeColor ||
        old.inactiveColor != inactiveColor;
  }
}
