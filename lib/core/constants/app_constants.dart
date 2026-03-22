import 'dart:math';
import 'package:flutter/material.dart';

class AppConstants {
  AppConstants._();

  static const appName = 'News Brahma';
  static const appTagline = 'Curated Lifestyle Stories';

  // Pagination
  static const feedPageSize = 20;
  static const commentsPageSize = 15;

  // Limits
  static const maxSlides = 8;
  static const minSlides = 3;
  static const slideContentMaxChars = 500;
  static const commentMaxChars = 500;
  static const maxFreeSlides = 6;

  // Cache
  static const offlineCacheStoryCount = 50;
  static const trendingRefreshMinutes = 15;
  static const heroRotationSeconds = 5;
}

class AnimationConstants {
  AnimationConstants._();

  // Spring physics for slide swiping
  static const springDamping = 0.8;
  static const springStiffness = 300.0;

  static SpringDescription get slideSpring => SpringDescription(
        mass: 1.0,
        stiffness: springStiffness,
        damping: springDamping * 2 * sqrt(springStiffness),
      );

  // Durations
  static const splashDuration = Duration(milliseconds: 2500);
  static const heroRotationInterval = Duration(seconds: 5);
  static const shimmerDuration = Duration(milliseconds: 1500);
  static const kenBurnsDuration = Duration(seconds: 12);
  static const searchDebounce = Duration(milliseconds: 300);

  // Curves
  static final defaultCurve = Curves.easeOutCubic;
  static final bounceCurve = Curves.elasticOut;
}
