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

/// Consistent border radii matching the Modern WhatsApp-inspired design system.
abstract final class AppRadii {
  static const double sm = 8;
  static const double iconBox = 12;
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

/// Raw Modern WhatsApp-inspired color palette.
/// Do not reference directly in feature screens;
/// use [AppSemanticColors] via `context.colors` instead.
abstract final class AppPalette {
  // Light neutrals (WhatsApp Light)
  static const Color lightCanvas = Color(0xFFF7F8FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceSubtle = Color(0xFFF0F2F5);
  static const Color lightBorderSubtle = Color(0xFFE9EDEF);
  static const Color lightBorderStrong = Color(0xFFD1D7DB);
  static const Color lightTextPrimary = Color(0xFF111B21);
  static const Color lightTextSecondary = Color(0xFF54656F);
  static const Color lightTextMuted = Color(0xFF667781);

  // Dark neutrals (WhatsApp Dark)
  static const Color darkCanvas = Color(0xFF0B141A);
  static const Color darkSurface = Color(0xFF182229);
  static const Color darkSurfaceSubtle = Color(0xFF202C33);
  static const Color darkBorderSubtle = Color(0xFF222E35);
  static const Color darkBorderStrong = Color(0xFF313D45);
  static const Color darkTextPrimary = Color(0xFFE9EDEF);
  static const Color darkTextSecondary = Color(0xFF8696A0);
  static const Color darkTextMuted = Color(0xFF667781);

  // WhatsApp Green brand & active pills
  static const Color brandLight = Color(0xFF1DAA61);
  static const Color brandDark = Color(0xFF21C063);
  static const Color navIndicatorBgLight = Color(0xFFD8FDD2);
  static const Color navIndicatorFgLight = Color(0xFF105A34);
  static const Color navIndicatorBgDark = Color(0xFF103629);
  static const Color navIndicatorFgDark = Color(0xFF25D366);

  // Semantic badges - Light
  static const Color freeBgLight = Color(0xFFD8FDD2);
  static const Color freeFgLight = Color(0xFF105A34);
  static const Color onlineBgLight = Color(0xFFE7F3FF);
  static const Color onlineFgLight = Color(0xFF0B57D0);
  static const Color physicalBgLight = Color(0xFFF0F2F5);
  static const Color physicalFgLight = Color(0xFF3B4A54);
  static const Color urgentBgLight = Color(0xFFFFF4E5);
  static const Color urgentFgLight = Color(0xFFB54708);

  // Semantic badges - Dark
  static const Color freeBgDark = Color(0xFF103629);
  static const Color freeFgDark = Color(0xFF25D366);
  static const Color onlineBgDark = Color(0xFF122B40);
  static const Color onlineFgDark = Color(0xFF66B2FF);
  static const Color physicalBgDark = Color(0xFF202C33);
  static const Color physicalFgDark = Color(0xFFD1D7DB);
  static const Color urgentBgDark = Color(0xFF332010);
  static const Color urgentFgDark = Color(0xFFFDBA74);
}
