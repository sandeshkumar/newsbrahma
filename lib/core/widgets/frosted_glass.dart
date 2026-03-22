import 'dart:ui';
import 'package:flutter/material.dart';

class FrostedGlass extends StatelessWidget {
  final Widget child;
  final double blurSigma;
  final Color? tintColor;
  final BorderRadius? borderRadius;

  const FrostedGlass({
    super.key,
    required this.child,
    this.blurSigma = 15,
    this.tintColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: Container(
          decoration: BoxDecoration(
            color: tintColor ??
                Theme.of(context)
                    .scaffoldBackgroundColor
                    .withValues(alpha: 0.3),
            borderRadius: borderRadius,
          ),
          child: child,
        ),
      ),
    );
  }
}
