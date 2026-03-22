import 'package:flutter/material.dart';

class AppSpacing {
  AppSpacing._();

  // Base spacing scale
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;
  static const double xxxl = 32.0;
  static const double huge = 48.0;

  // Padding presets
  static const pagePadding = EdgeInsets.symmetric(horizontal: 16.0);
  static const cardPadding = EdgeInsets.all(16.0);
  static const cardPaddingSmall = EdgeInsets.all(12.0);
  static const sectionPadding = EdgeInsets.symmetric(vertical: 24.0);

  // Border radius
  static const radiusSm = 8.0;
  static const radiusMd = 12.0;
  static const radiusLg = 16.0;
  static const radiusXl = 20.0;
  static const radiusFull = 999.0;

  static final borderRadiusSm = BorderRadius.circular(radiusSm);
  static final borderRadiusMd = BorderRadius.circular(radiusMd);
  static final borderRadiusLg = BorderRadius.circular(radiusLg);
  static final borderRadiusXl = BorderRadius.circular(radiusXl);
}
