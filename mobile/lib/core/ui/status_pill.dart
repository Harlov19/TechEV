import 'package:flutter/material.dart';
import 'package:techev/core/theme/app_theme.dart';
import 'package:techev/core/theme/tokens.dart';

enum StatusPillTone {
  free,
  online,
  physical,
  urgent,
  neutral,
}

/// Compact rounded badge for pricing, format, and deadline status.
class StatusPill extends StatelessWidget {
  const StatusPill({
    super.key,
    required this.label,
    this.tone = StatusPillTone.neutral,
    this.icon,
  });

  final String label;
  final StatusPillTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = _resolveColors(context);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadii.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: fg),
            const SizedBox(width: AppSpacing.xxs),
          ],
          Text(
            label,
            style: context.text.badge.copyWith(color: fg),
          ),
        ],
      ),
    );
  }

  (Color, Color) _resolveColors(BuildContext context) {
    final c = context.colors;
    return switch (tone) {
      StatusPillTone.free => (c.badgeFreeBg, c.badgeFreeFg),
      StatusPillTone.online => (c.badgeOnlineBg, c.badgeOnlineFg),
      StatusPillTone.physical => (c.badgePhysicalBg, c.badgePhysicalFg),
      StatusPillTone.urgent => (c.badgeUrgentBg, c.badgeUrgentFg),
      StatusPillTone.neutral => (c.bgSurfaceSubtle, c.textSecondary),
    };
  }
}
