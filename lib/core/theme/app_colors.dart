import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Light mode
  static const lightBackground = Color(0xFFFFFFFF);
  static const lightSurface = Color(0xFFF9FAFB);
  static const lightCard = Color(0xFFF9FAFB);
  static const lightPrimaryText = Color(0xFF111827);
  static const lightSecondaryText = Color(0xFF6B7280);
  static const lightDivider = Color(0xFFE5E7EB);
  static const lightAccent = Color(0xFFE12828);
  static const lightPremiumGold = Color(0xFFB8860B);

  // Dark mode
  static const darkBackground = Color(0xFF0A0E1A);
  static const darkSurface = Color(0xFF141829);
  static const darkCard = Color(0xFF141829);
  static const darkPrimaryText = Color(0xFFF1F5F9);
  static const darkSecondaryText = Color(0xFF94A3B8);
  static const darkDivider = Color(0xFF1E293B);
  static const darkAccent = Color(0xFFF52828);
  static const darkPremiumGold = Color(0xFFFBBF24);

  // Category-adaptive colors
  static const foodWarm = Color(0xFFE85D04);
  static const wellnessCool = Color(0xFF0EA5E9);
  static const fashionRich = Color(0xFF7C3AED);
  static const travelEarthy = Color(0xFF059669);
  static const hotelLuxury = Color(0xFFB8860B);
  static const techBlue = Color(0xFF3B82F6);
  static const healthGreen = Color(0xFF10B981);
  static const restaurantRed = Color(0xFFDC2626);

  // Semantic colors
  static const error = Color(0xFFDC2626);
  static const success = Color(0xFF059669);
  static const warning = Color(0xFFF59E0B);

  static Color categoryColor(String categorySlug) {
    return switch (categorySlug.toLowerCase()) {
      'restaurants' || 'food' => foodWarm,
      'wellness' || 'spa' => wellnessCool,
      'fashion' || 'style' => fashionRich,
      'travel' || 'adventure' => travelEarthy,
      'hotels' || 'luxury' => hotelLuxury,
      'tech' || 'technology' => techBlue,
      'health' => healthGreen,
      _ => foodWarm,
    };
  }

  static Color categoryColorLight(String categorySlug) {
    return categoryColor(categorySlug).withValues(alpha: 0.12);
  }
}
