import 'package:flutter/material.dart';
import 'package:techev/core/theme/tokens.dart';

/// Semantic colors for the TechEv Modern WhatsApp-inspired theme.
/// Access via `context.colors`.
@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({
    required this.bgCanvas,
    required this.bgSurface,
    required this.bgSurfaceSubtle,
    required this.borderSubtle,
    required this.borderStrong,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.brandPrimary,
    required this.ctaPrimaryBg,
    required this.ctaPrimaryFg,
    required this.navIndicatorBg,
    required this.navIndicatorFg,
    required this.badgeFreeBg,
    required this.badgeFreeFg,
    required this.badgeOnlineBg,
    required this.badgeOnlineFg,
    required this.badgePhysicalBg,
    required this.badgePhysicalFg,
    required this.badgeUrgentBg,
    required this.badgeUrgentFg,
  });

  final Color bgCanvas;
  final Color bgSurface;
  final Color bgSurfaceSubtle;
  final Color borderSubtle;
  final Color borderStrong;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color brandPrimary;
  final Color ctaPrimaryBg;
  final Color ctaPrimaryFg;
  final Color navIndicatorBg;
  final Color navIndicatorFg;
  final Color badgeFreeBg;
  final Color badgeFreeFg;
  final Color badgeOnlineBg;
  final Color badgeOnlineFg;
  final Color badgePhysicalBg;
  final Color badgePhysicalFg;
  final Color badgeUrgentBg;
  final Color badgeUrgentFg;

  static const AppSemanticColors light = AppSemanticColors(
    bgCanvas: AppPalette.lightCanvas,
    bgSurface: AppPalette.lightSurface,
    bgSurfaceSubtle: AppPalette.lightSurfaceSubtle,
    borderSubtle: AppPalette.lightBorderSubtle,
    borderStrong: AppPalette.lightBorderStrong,
    textPrimary: AppPalette.lightTextPrimary,
    textSecondary: AppPalette.lightTextSecondary,
    textMuted: AppPalette.lightTextMuted,
    brandPrimary: AppPalette.brandLight,
    ctaPrimaryBg: AppPalette.brandLight,
    ctaPrimaryFg: AppPalette.lightSurface,
    navIndicatorBg: AppPalette.navIndicatorBgLight,
    navIndicatorFg: AppPalette.navIndicatorFgLight,
    badgeFreeBg: AppPalette.freeBgLight,
    badgeFreeFg: AppPalette.freeFgLight,
    badgeOnlineBg: AppPalette.onlineBgLight,
    badgeOnlineFg: AppPalette.onlineFgLight,
    badgePhysicalBg: AppPalette.physicalBgLight,
    badgePhysicalFg: AppPalette.physicalFgLight,
    badgeUrgentBg: AppPalette.urgentBgLight,
    badgeUrgentFg: AppPalette.urgentFgLight,
  );

  static const AppSemanticColors dark = AppSemanticColors(
    bgCanvas: AppPalette.darkCanvas,
    bgSurface: AppPalette.darkSurface,
    bgSurfaceSubtle: AppPalette.darkSurfaceSubtle,
    borderSubtle: AppPalette.darkBorderSubtle,
    borderStrong: AppPalette.darkBorderStrong,
    textPrimary: AppPalette.darkTextPrimary,
    textSecondary: AppPalette.darkTextSecondary,
    textMuted: AppPalette.darkTextMuted,
    brandPrimary: AppPalette.brandDark,
    ctaPrimaryBg: AppPalette.brandDark,
    ctaPrimaryFg: AppPalette.darkCanvas,
    navIndicatorBg: AppPalette.navIndicatorBgDark,
    navIndicatorFg: AppPalette.navIndicatorFgDark,
    badgeFreeBg: AppPalette.freeBgDark,
    badgeFreeFg: AppPalette.freeFgDark,
    badgeOnlineBg: AppPalette.onlineBgDark,
    badgeOnlineFg: AppPalette.onlineFgDark,
    badgePhysicalBg: AppPalette.physicalBgDark,
    badgePhysicalFg: AppPalette.physicalFgDark,
    badgeUrgentBg: AppPalette.urgentBgDark,
    badgeUrgentFg: AppPalette.urgentFgDark,
  );

  @override
  AppSemanticColors copyWith({
    Color? bgCanvas,
    Color? bgSurface,
    Color? bgSurfaceSubtle,
    Color? borderSubtle,
    Color? borderStrong,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? brandPrimary,
    Color? ctaPrimaryBg,
    Color? ctaPrimaryFg,
    Color? navIndicatorBg,
    Color? navIndicatorFg,
    Color? badgeFreeBg,
    Color? badgeFreeFg,
    Color? badgeOnlineBg,
    Color? badgeOnlineFg,
    Color? badgePhysicalBg,
    Color? badgePhysicalFg,
    Color? badgeUrgentBg,
    Color? badgeUrgentFg,
  }) {
    return AppSemanticColors(
      bgCanvas: bgCanvas ?? this.bgCanvas,
      bgSurface: bgSurface ?? this.bgSurface,
      bgSurfaceSubtle: bgSurfaceSubtle ?? this.bgSurfaceSubtle,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      borderStrong: borderStrong ?? this.borderStrong,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      brandPrimary: brandPrimary ?? this.brandPrimary,
      ctaPrimaryBg: ctaPrimaryBg ?? this.ctaPrimaryBg,
      ctaPrimaryFg: ctaPrimaryFg ?? this.ctaPrimaryFg,
      navIndicatorBg: navIndicatorBg ?? this.navIndicatorBg,
      navIndicatorFg: navIndicatorFg ?? this.navIndicatorFg,
      badgeFreeBg: badgeFreeBg ?? this.badgeFreeBg,
      badgeFreeFg: badgeFreeFg ?? this.badgeFreeFg,
      badgeOnlineBg: badgeOnlineBg ?? this.badgeOnlineBg,
      badgeOnlineFg: badgeOnlineFg ?? this.badgeOnlineFg,
      badgePhysicalBg: badgePhysicalBg ?? this.badgePhysicalBg,
      badgePhysicalFg: badgePhysicalFg ?? this.badgePhysicalFg,
      badgeUrgentBg: badgeUrgentBg ?? this.badgeUrgentBg,
      badgeUrgentFg: badgeUrgentFg ?? this.badgeUrgentFg,
    );
  }

  @override
  AppSemanticColors lerp(covariant ThemeExtension<AppSemanticColors>? other, double t) {
    if (other is! AppSemanticColors) return this;
    return AppSemanticColors(
      bgCanvas: Color.lerp(bgCanvas, other.bgCanvas, t)!,
      bgSurface: Color.lerp(bgSurface, other.bgSurface, t)!,
      bgSurfaceSubtle: Color.lerp(bgSurfaceSubtle, other.bgSurfaceSubtle, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      brandPrimary: Color.lerp(brandPrimary, other.brandPrimary, t)!,
      ctaPrimaryBg: Color.lerp(ctaPrimaryBg, other.ctaPrimaryBg, t)!,
      ctaPrimaryFg: Color.lerp(ctaPrimaryFg, other.ctaPrimaryFg, t)!,
      navIndicatorBg: Color.lerp(navIndicatorBg, other.navIndicatorBg, t)!,
      navIndicatorFg: Color.lerp(navIndicatorFg, other.navIndicatorFg, t)!,
      badgeFreeBg: Color.lerp(badgeFreeBg, other.badgeFreeBg, t)!,
      badgeFreeFg: Color.lerp(badgeFreeFg, other.badgeFreeFg, t)!,
      badgeOnlineBg: Color.lerp(badgeOnlineBg, other.badgeOnlineBg, t)!,
      badgeOnlineFg: Color.lerp(badgeOnlineFg, other.badgeOnlineFg, t)!,
      badgePhysicalBg: Color.lerp(badgePhysicalBg, other.badgePhysicalBg, t)!,
      badgePhysicalFg: Color.lerp(badgePhysicalFg, other.badgePhysicalFg, t)!,
      badgeUrgentBg: Color.lerp(badgeUrgentBg, other.badgeUrgentBg, t)!,
      badgeUrgentFg: Color.lerp(badgeUrgentFg, other.badgeUrgentFg, t)!,
    );
  }
}
