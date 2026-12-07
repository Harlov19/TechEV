import 'package:flutter/material.dart';
import 'package:techev/core/theme/app_theme.dart';
import 'package:techev/core/theme/tokens.dart';
import 'package:techev/core/ui/ui.dart';
import 'package:techev/features/events/domain/entities/tech_event.dart';
import 'package:techev/features/events/presentation/mappers/event_ui_mapper.dart';
import 'package:techev/features/saved/presentation/controllers/saved_controller.dart';

class EventDetailPage extends StatelessWidget {
  const EventDetailPage({
    super.key,
    required this.event,
    required this.savedController,
  });

  final TechEvent event;
  final SavedController savedController;

  void _showStubSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return ListenableBuilder(
      listenable: savedController,
      builder: (context, _) {
        final isSaved = savedController.isSaved(event.id);

        return Scaffold(
          appBar: AppBar(
            actions: [
              IconButton(
                tooltip: 'Save event',
                onPressed: () => savedController.toggle(event.id),
                icon: Icon(
                  isSaved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: isSaved ? colors.brandPrimary : colors.textPrimary,
                ),
              ),
              IconButton(
                tooltip: 'Share event link',
                onPressed: () => _showStubSnack(
                  context,
                  'Share link ready: techev.et/e/${event.slug}',
                ),
                icon: const Icon(Icons.ios_share_rounded),
              ),
              const SizedBox(width: AppSpacing.xs),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.xs,
              AppSpacing.md,
              AppSpacing.xxl,
            ),
            children: [
              _BannerPlaceholder(event: event),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: [
                  StatusPill(
                    label: EventUiMapper.categoryLabel(event.category),
                    icon: EventUiMapper.categoryIcon(event.category),
                  ),
                  StatusPill(
                    label: EventUiMapper.formatLabel(event.format),
                    tone: EventUiMapper.formatTone(event.format),
                  ),
                  StatusPill(
                    label: event.priceLabel,
                    tone: event.isFree
                        ? StatusPillTone.free
                        : StatusPillTone.neutral,
                  ),
                  if (event.deadlineLabel != null)
                    StatusPill(
                      label: event.deadlineLabel!,
                      tone: StatusPillTone.urgent,
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(event.title, style: context.text.displayTitle),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                child: OrganizerRow(
                  name: event.organizerName,
                  isVerified: event.organizerVerified,
                  subtitle: 'Hosted by',
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppCard(
                child: Column(
                  children: [
                    IconInfoRow(
                      icon: Icons.calendar_today_rounded,
                      title: event.dateLabel,
                      subtitle: event.timeRangeLabel,
                      highlightTitle: true,
                      trailing: Icon(
                        Icons.add_alert_outlined,
                        size: 18,
                        color: colors.textMuted,
                      ),
                      onTap: () =>
                          _showStubSnack(context, 'Calendar reminder preview'),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
                      child: Divider(),
                    ),
                    IconInfoRow(
                      icon: event.format == EventFormat.online
                          ? Icons.videocam_outlined
                          : Icons.location_on_outlined,
                      title: event.venueName,
                      subtitle: event.format == EventFormat.online
                          ? 'Remote · Ethiopia'
                          : '${event.subCity}, ${event.city}',
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
                      child: Divider(),
                    ),
                    IconInfoRow(
                      icon: Icons.link_rounded,
                      title: 'Original Announcement',
                      subtitle: event.sourceUrl,
                      trailing: Icon(
                        Icons.open_in_new_rounded,
                        size: 16,
                        color: colors.textMuted,
                      ),
                      onTap: () => _showStubSnack(
                        context,
                        'Opens source: ${event.sourceUrl}',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text('About Event', style: context.text.sectionTitle),
              const SizedBox(height: AppSpacing.xs),
              AppCard(
                child: Text(event.description, style: context.text.body),
              ),
            ],
          ),
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              color: colors.bgSurface,
              border: Border(
                top: BorderSide(
                  color: colors.borderSubtle,
                  width: AppSizes.borderWidth,
                ),
              ),
            ),
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
              AppSpacing.md,
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  Expanded(
                    child: AppSecondaryButton(
                      label: isSaved ? 'Saved' : 'Save',
                      icon: isSaved
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      onPressed: () => savedController.toggle(event.id),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    flex: 2,
                    child: AppPrimaryButton(
                      label: 'Register',
                      icon: Icons.open_in_new_rounded,
                      onPressed: () => _showStubSnack(
                        context,
                        'Opens registration: ${event.registrationUrl}',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _BannerPlaceholder extends StatelessWidget {
  const _BannerPlaceholder({required this.event});

  final TechEvent event;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      height: 176,
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.bgSurfaceSubtle,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(
          color: colors.borderSubtle,
          width: AppSizes.borderWidth,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            EventUiMapper.categoryIcon(event.category),
            size: 40,
            color: colors.brandPrimary,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Event Cover Flyer (16:9)',
            style: context.text.meta.copyWith(color: colors.textMuted),
          ),
        ],
      ),
    );
  }
}
