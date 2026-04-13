import 'package:flutter/material.dart';

/// SlinkyPannelParameter is a class that handles panel parameters.
class SlinkyPanelParameter {
   SlinkyPanelParameter({
    required this.contents,
    this.maxSize = 1.0,
    this.minSize = 0.6,
    this.borderRadius = const BorderRadius.vertical(top: Radius.circular(32)),
  })  : assert(minSize >= 0.0),
        assert(maxSize <= 1.0),
        assert(maxSize > minSize);

  /// The widget displayed at the top in the Panel.

  /// The widget's displayed in the Panel.
  /// The widget's must be Sliver widgets.
  final List<Widget> contents;

  /// The maximum fractional value of the panel height to use when displaying the panel.
  /// The default value is `0.9`.
  final double maxSize;

  /// The minimum fractional value of the panel height to use when displaying the panel.
  /// The default value is `0.4`.
  final double minSize;

  /// The rounded corners of panel.
  final BorderRadiusGeometry borderRadius;

  /// Creates a copy of this SlinkyPanelParameter but with the given fields replaced with the new values.
  SlinkyPanelParameter copyWith({
    SliverAppBar? appBar,
    List<Widget>? contents,
    double? maxSize,
    double? minSize,
    BorderRadiusGeometry? borderRadius,
  }) {
    return SlinkyPanelParameter(
      contents: contents ?? this.contents,
      maxSize: maxSize ?? this.maxSize,
      minSize: minSize ?? this.minSize,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }
}
