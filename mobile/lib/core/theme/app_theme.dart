import 'package:flutter/material.dart';
import 'package:techev/core/theme/app_semantic_colors.dart';
import 'package:techev/core/theme/app_text_styles.dart';
import 'package:techev/core/theme/tokens.dart';

/// Builds the Light and Dark Material [ThemeData] backed by Luma-inspired tokens.
abstract final class AppTheme {
  static ThemeData get light => _buildTheme(
        brightness: Brightness.light,
        colors: AppSemanticColors.light,
      );

  static ThemeData get dark => _buildTheme(
        brightness: Brightness.dark,
        colors: AppSemanticColors.dark,
      );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required AppSemanticColors colors,
  }) {
    final textStyles = AppTextStyles.fromColors(colors);

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: colors.brandPrimary,
      onPrimary: Colors.white,
      secondary: colors.ctaPrimaryBg,
      onSecondary: colors.ctaPrimaryFg,
      error: colors.badgeUrgentFg,
      onError: Colors.white,
      surface: colors.bgSurface,
      onSurface: colors.textPrimary,
      outline: colors.borderSubtle,
      outlineVariant: colors.borderStrong,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.bgCanvas,
      dividerColor: colors.borderSubtle,
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: colors.bgCanvas,
        foregroundColor: colors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textStyles.screenTitle,
      ),
      dividerTheme: DividerThemeData(
        color: colors.borderSubtle,
        thickness: AppSizes.borderWidth,
        space: AppSizes.borderWidth,
      ),
      cardTheme: CardThemeData(
        color: colors.bgSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.lg),
          side: BorderSide(
            color: colors.borderSubtle,
            width: AppSizes.borderWidth,
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.bgSurface,
        elevation: 0,
        height: 64,
        indicatorColor: colors.bgSurfaceSubtle,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return textStyles.badge.copyWith(
            color: isSelected ? colors.textPrimary : colors.textMuted,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 22,
            color: isSelected ? colors.textPrimary : colors.textMuted,
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.bgSurface,
        hintStyle: textStyles.body.copyWith(color: colors.textMuted),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: BorderSide(color: colors.borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: BorderSide(color: colors.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: BorderSide(color: colors.borderStrong, width: 1.5),
        ),
      ),
      extensions: <ThemeExtension<dynamic>>[
        colors,
        textStyles,
      ],
    );
  }
}

/// Ergonomic accessors for theme extensions in widgets.
extension ThemeContextX on BuildContext {
  AppSemanticColors get colors =>
      Theme.of(this).extension<AppSemanticColors>() ?? AppSemanticColors.light;

  AppTextStyles get text =>
      Theme.of(this).extension<AppTextStyles>() ??
      AppTextStyles.fromColors(colors);

  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
