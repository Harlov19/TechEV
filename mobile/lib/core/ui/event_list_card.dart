import 'package:flutter/material.dart';
import 'package:techev/core/theme/app_theme.dart';
import 'package:techev/core/theme/tokens.dart';
import 'package:techev/core/ui/app_card.dart';
import 'package:techev/core/ui/status_pill.dart';

/// Compact Luma-inspired event feed card with 76x76 rounded-square thumbnail.
class EventListCard extends StatelessWidget {
  const EventListCard({
    super.key,
    required this.title,
    required this.dateLabel,
    required this.locationOrHostLabel,
    required this.formatLabel,
    required this.formatTone,
    required this.priceLabel,
    required this.isFree,
    this.deadlineLabel,
    this.categoryIcon = Icons.event_rounded,
    this.isSaved = false,
    this.onTap,
    this.onToggleSave,
  });

  final String title;
  final String dateLabel;
  final String locationOrHostLabel;
  final String formatLabel;
  final StatusPillTone formatTone;
  final String priceLabel;
  final bool isFree;
  final String? deadlineLabel;
  final IconData categoryIcon;
  final bool isSaved;
  final VoidCallback? onTap;
  final VoidCallback? onToggleSave;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.sm),
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _EventThumbnail(icon: categoryIcon),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        dateLabel,
                        style: context.text.meta.copyWith(
                          color: colors.brandPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (onToggleSave != null)
                      GestureDetector(
                        onTap: onToggleSave,
                        behavior: HitTestBehavior.opaque,
                        child: Padding(
                          padding: const EdgeInsets.only(left: AppSpacing.xs),
                          child: Icon(
                            isSaved
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            size: 18,
                            color: isSaved
                                ? colors.brandPrimary
                                : colors.textMuted,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  title,
                  style: context.text.cardTitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  locationOrHostLabel,
                  style: context.text.meta.copyWith(color: colors.textSecondary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xs),
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xxs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    StatusPill(label: formatLabel, tone: formatTone),
                    StatusPill(
                      label: priceLabel,
                      tone: isFree
                          ? StatusPillTone.free
                          : StatusPillTone.neutral,
                    ),
                    if (deadlineLabel != null)
                      StatusPill(
                        label: deadlineLabel!,
                        tone: StatusPillTone.urgent,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EventThumbnail extends StatelessWidget {
  const _EventThumbnail({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      width: AppSizes.eventThumb,
      height: AppSizes.eventThumb,
      decoration: BoxDecoration(
        color: colors.bgSurfaceSubtle,
        borderRadius: BorderRadius.circular(AppRadii.md),
        border: Border.all(
          color: colors.borderSubtle,
          width: AppSizes.borderWidth,
        ),
      ),
      child: Icon(
        icon,
        size: 28,
        color: colors.textPrimary,
      ),
    );
  }
}
