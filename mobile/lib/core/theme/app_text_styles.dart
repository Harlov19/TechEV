import 'package:flutter/material.dart';
import 'package:techev/core/theme/app_semantic_colors.dart';

/// Semantic typography styles for TechEv.
/// Access via `context.text`.
@immutable
class AppTextStyles extends ThemeExtension<AppTextStyles> {
  const AppTextStyles({
    required this.displayTitle,
    required this.screenTitle,
    required this.sectionTitle,
    required this.cardTitle,
    required this.body,
    required this.meta,
    required this.badge,
  });

  final TextStyle displayTitle;
  final TextStyle screenTitle;
  final TextStyle sectionTitle;
  final TextStyle cardTitle;
  final TextStyle body;
  final TextStyle meta;
  final TextStyle badge;

  /// Builds typography bound to the given semantic palette.
  /// Add `fontFamily: 'Plus Jakarta Sans'` once font assets or `google_fonts` are bundled.
  factory AppTextStyles.fromColors(AppSemanticColors colors) {
    const tabular = <FontFeature>[FontFeature.tabularFigures()];
    return AppTextStyles(
      displayTitle: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 1.20,
        letterSpacing: -0.4,
        color: colors.textPrimary,
      ),
      screenTitle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 1.25,
        letterSpacing: -0.3,
        color: colors.textPrimary,
      ),
      sectionTitle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.30,
        letterSpacing: -0.2,
        color: colors.textPrimary,
      ),
      cardTitle: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        height: 1.30,
        letterSpacing: -0.1,
        color: colors.textPrimary,
      ),
      body: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.50,
        color: colors.textSecondary,
      ),
      meta: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        height: 1.35,
        fontFeatures: tabular,
        color: colors.textSecondary,
      ),
      badge: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        height: 1.10,
        letterSpacing: 0.1,
        fontFeatures: tabular,
        color: colors.textPrimary,
      ),
    );
  }

  @override
  AppTextStyles copyWith({
    TextStyle? displayTitle,
    TextStyle? screenTitle,
    TextStyle? sectionTitle,
    TextStyle? cardTitle,
    TextStyle? body,
    TextStyle? meta,
    TextStyle? badge,
  }) {
    return AppTextStyles(
      displayTitle: displayTitle ?? this.displayTitle,
      screenTitle: screenTitle ?? this.screenTitle,
      sectionTitle: sectionTitle ?? this.sectionTitle,
      cardTitle: cardTitle ?? this.cardTitle,
      body: body ?? this.body,
      meta: meta ?? this.meta,
      badge: badge ?? this.badge,
    );
  }

  @override
  AppTextStyles lerp(covariant ThemeExtension<AppTextStyles>? other, double t) {
    if (other is! AppTextStyles) return this;
    return AppTextStyles(
      displayTitle: TextStyle.lerp(displayTitle, other.displayTitle, t)!,
      screenTitle: TextStyle.lerp(screenTitle, other.screenTitle, t)!,
      sectionTitle: TextStyle.lerp(sectionTitle, other.sectionTitle, t)!,
      cardTitle: TextStyle.lerp(cardTitle, other.cardTitle, t)!,
      body: TextStyle.lerp(body, other.body, t)!,
      meta: TextStyle.lerp(meta, other.meta, t)!,
      badge: TextStyle.lerp(badge, other.badge, t)!,
    );
  }
}
