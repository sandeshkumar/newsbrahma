import 'package:flutter/material.dart';

class GradientOverlay extends StatelessWidget {
  final double? height;
  final AlignmentGeometry begin;
  final AlignmentGeometry end;
  final List<Color>? colors;
  final Widget? child;

  const GradientOverlay({
    super.key,
    this.height,
    this.begin = Alignment.topCenter,
    this.end = Alignment.bottomCenter,
    this.colors,
    this.child,
  });

  factory GradientOverlay.bottom({double? height, Widget? child}) {
    return GradientOverlay(
      height: height,
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Colors.transparent,
        Colors.black.withValues(alpha: 0.3),
        Colors.black.withValues(alpha: 0.7),
        Colors.black.withValues(alpha: 0.9),
      ],
      child: child,
    );
  }

  factory GradientOverlay.full({Widget? child}) {
    return GradientOverlay(
      colors: [
        Colors.black.withValues(alpha: 0.1),
        Colors.black.withValues(alpha: 0.4),
        Colors.black.withValues(alpha: 0.7),
      ],
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: begin,
          end: end,
          colors: colors ??
              [
                Colors.transparent,
                Colors.black.withValues(alpha: 0.7),
              ],
        ),
      ),
      child: child,
    );
  }
}
