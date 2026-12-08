import 'package:flutter/material.dart';
import 'package:techev/core/theme/app_theme.dart';
import 'package:techev/core/theme/tokens.dart';

/// WhatsApp-style flat pill primary CTA button.
class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isExpanded = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: colors.ctaPrimaryBg,
        foregroundColor: colors.ctaPrimaryFg,
        disabledBackgroundColor: colors.bgSurfaceSubtle,
        disabledForegroundColor: colors.textMuted,
        elevation: 0,
        minimumSize: Size(isExpanded ? double.infinity : 0, AppSizes.buttonHeight),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        shape: const StadiumBorder(),
        textStyle: context.text.cardTitle,
      ),
      child: Row(
        mainAxisSize: isExpanded ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 18),
            const SizedBox(width: AppSpacing.xs),
          ],
          Text(label),
        ],
      ),
    );
  }
}

/// Outlined pill secondary button using 1px subtle border.
class AppSecondaryButton extends StatelessWidget {
  const AppSecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isExpanded = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        backgroundColor: colors.bgSurface,
        foregroundColor: colors.brandPrimary,
        elevation: 0,
        minimumSize: Size(isExpanded ? double.infinity : 0, AppSizes.buttonHeight),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        side: BorderSide(
          color: colors.borderStrong,
          width: AppSizes.borderWidth,
        ),
        shape: const StadiumBorder(),
        textStyle: context.text.cardTitle,
      ),
      child: Row(
        mainAxisSize: isExpanded ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 18),
            const SizedBox(width: AppSpacing.xs),
          ],
          Text(label),
        ],
      ),
    );
  }
}
