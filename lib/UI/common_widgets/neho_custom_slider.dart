import 'package:flutter/material.dart';

/// Gradient track that draws the inactive background and a gradient
/// active portion up to the thumb. Implements getPreferredRect for
/// latest Flutter SDK compatibility.
class GradientTrackShape extends SliderTrackShape {
  final LinearGradient gradient;
  final Color backgroundColor;

  GradientTrackShape({
    required this.gradient,
    required this.backgroundColor,
  });

  /// Return the rectangle where the track will be painted.
  /// This must match the SDK's expected signature.
  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final double trackHeight = sliderTheme.trackHeight ?? 4.0;
    final double trackLeft = offset.dx;
    final double trackTop = offset.dy + (parentBox.size.height - trackHeight) / 2;
    final double trackWidth = parentBox.size.width;
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }

  /// Paint the track. This signature includes the nullable secondaryOffset
  /// to match the most recent Flutter SDK signatures.
  @override
  void paint(
      PaintingContext context,
      Offset offset, {
        required Animation<double> enableAnimation,
        bool isDiscrete = false,
        bool isEnabled = false,
        required RenderBox parentBox,
        Offset? secondaryOffset,
        required SliderThemeData sliderTheme,
        required TextDirection textDirection,
        required Offset thumbCenter,
      }) {
    final Canvas canvas = context.canvas;

    final double trackHeight = sliderTheme.trackHeight ?? 4.0;
    final double radius = trackHeight / 2.0;

    // Preferred rect for the full track
    final Rect trackRect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
      isEnabled: isEnabled,
      isDiscrete: isDiscrete,
    );

    final RRect fullRRect = RRect.fromRectAndRadius(trackRect, Radius.circular(radius));

    // Draw inactive/background track
    final Paint inactivePaint = Paint()..color = backgroundColor;
    canvas.drawRRect(fullRRect, inactivePaint);

    // Active (filled) portion: left -> thumbCenter.dx (clamped inside track)
    final double right = thumbCenter.dx.clamp(trackRect.left, trackRect.right);
    final Rect activeRect = Rect.fromLTRB(trackRect.left, trackRect.top, right + 10, trackRect.bottom);

    if (activeRect.width > 0) {
      final Paint activePaint = Paint()..shader = gradient.createShader(activeRect);
      final RRect activeRRect = RRect.fromRectAndRadius(activeRect, Radius.circular(radius));
      canvas.drawRRect(activeRRect, activePaint);
    }
  }
}
