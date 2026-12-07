import 'package:flutter/material.dart';
import 'package:techev/core/theme/app_theme.dart';
import 'package:techev/core/theme/tokens.dart';

/// Displays an organizer avatar/initials badge, name, and optional verified badge.
class OrganizerRow extends StatelessWidget {
  const OrganizerRow({
    super.key,
    required this.name,
    this.isVerified = false,
    this.subtitle,
    this.onTap,
  });

  final String name;
  final bool isVerified;
  final String? subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final initial = name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase();

    final row = Row(
      children: [
        Container(
          width: AppSizes.avatarSm,
          height: AppSizes.avatarSm,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: colors.bgSurfaceSubtle,
            borderRadius: BorderRadius.circular(AppRadii.sm),
            border: Border.all(
              color: colors.borderSubtle,
              width: AppSizes.borderWidth,
            ),
          ),
          child: Text(
            initial,
            style: context.text.badge.copyWith(
              color: colors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.xs),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      name,
                      style: context.text.meta.copyWith(
                        color: colors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (isVerified) ...[
                    const SizedBox(width: AppSpacing.xxs),
                    Icon(
                      Icons.verified_rounded,
                      size: 15,
                      color: colors.brandPrimary,
                    ),
                  ],
                ],
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  style: context.text.badge.copyWith(
                    color: colors.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),
      ],
    );

    if (onTap == null) return row;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.sm),
      child: row,
    );
  }
}
