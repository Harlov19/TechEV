import 'package:flutter/material.dart';

/// 4px base spacing scale used across all layouts and components.
abstract final class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
}

/// Consistent border radii matching the Luma-inspired design system.
abstract final class AppRadii {
  static const double sm = 8;
  static const double iconBox = 10;
  static const double md = 12;
  static const double lg = 16;
  static const double pill = 999;
}

/// Standardized component dimensions.
abstract final class AppSizes {
  static const double buttonHeight = 48;
  static const double searchBarHeight = 44;
  static const double chipHeight = 36;
  static const double iconBox = 40;
  static const double eventThumb = 76;
  static const double avatarSm = 28;
  static const double borderWidth = 1;
}

/// Standard animation durations.
abstract final class AppDurations {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 250);
}

/// Raw color palette. Do not reference directly in feature screens;
/// use [AppSemanticColors] via `context.colors` instead.
abstract final class AppPalette {
  // Light neutrals
  static const Color lightCanvas = Color(0xFFF7F7F8);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceSubtle = Color(0xFFF0F1F4);
  static const Color lightBorderSubtle = Color(0xFFE4E6EB);
  static const Color lightBorderStrong = Color(0xFFD0D5DD);
  static const Color lightTextPrimary = Color(0xFF111318);
  static const Color lightTextSecondary = Color(0xFF525866);
  static const Color lightTextMuted = Color(0xFF868C98);

  // Dark neutrals
  static const Color darkCanvas = Color(0xFF111214);
  static const Color darkSurface = Color(0xFF1A1B1E);
  static const Color darkSurfaceSubtle = Color(0xFF23252A);
  static const Color darkBorderSubtle = Color(0xFF2A2D34);
  static const Color darkBorderStrong = Color(0xFF3B3F49);
  static const Color darkTextPrimary = Color(0xFFF4F5F7);
  static const Color darkTextSecondary = Color(0xFFA1A7B3);
  static const Color darkTextMuted = Color(0xFF6E7482);

  // Brand
  static const Color brandLight = Color(0xFF2563EB);
  static const Color brandDark = Color(0xFF3B82F6);

  // Semantic badges - Light
  static const Color freeBgLight = Color(0xFFECFDF3);
  static const Color freeFgLight = Color(0xFF067647);
  static const Color onlineBgLight = Color(0xFFEFF6FF);
  static const Color onlineFgLight = Color(0xFF1D4ED8);
  static const Color physicalBgLight = Color(0xFFF3F4F6);
  static const Color physicalFgLight = Color(0xFF374151);
  static const Color urgentBgLight = Color(0xFFFFF7ED);
  static const Color urgentFgLight = Color(0xFFC2410C);

  // Semantic badges - Dark
  static const Color freeBgDark = Color(0xFF0B2E1E);
  static const Color freeFgDark = Color(0xFF4ADE80);
  static const Color onlineBgDark = Color(0xFF13233D);
  static const Color onlineFgDark = Color(0xFF60A5FA);
  static const Color physicalBgDark = Color(0xFF23252A);
  static const Color physicalFgDark = Color(0xFFD1D5DB);
  static const Color urgentBgDark = Color(0xFF331B0E);
  static const Color urgentFgDark = Color(0xFFFB923C);
}
