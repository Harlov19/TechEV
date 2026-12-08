import 'package:flutter/material.dart';
import 'package:techev/core/theme/app_theme.dart';
import 'package:techev/core/theme/tokens.dart';

/// WhatsApp-style pill filter chip used for categories, cities, and formats.
class CategoryChip extends StatelessWidget {
  const CategoryChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final bg = selected ? colors.navIndicatorBg : colors.bgSurfaceSubtle;
    final fg = selected ? colors.navIndicatorFg : colors.textSecondary;

    return Material(
      color: bg,
      elevation: 0,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: AppSizes.chipHeight,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 15, color: fg),
                  const SizedBox(width: AppSpacing.xxs + 2),
                ],
                Text(
                  label,
                  style: context.text.meta.copyWith(
                    color: fg,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
