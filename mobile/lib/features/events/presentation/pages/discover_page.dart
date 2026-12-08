import 'package:flutter/material.dart';
import 'package:techev/core/theme/app_theme.dart';
import 'package:techev/core/theme/tokens.dart';
import 'package:techev/core/ui/ui.dart';
import 'package:techev/features/events/domain/entities/tech_event.dart';
import 'package:techev/features/events/presentation/controllers/discover_controller.dart';
import 'package:techev/features/events/presentation/mappers/event_ui_mapper.dart';
import 'package:techev/features/events/presentation/pages/event_detail_page.dart';
import 'package:techev/features/saved/presentation/controllers/saved_controller.dart';

class DiscoverPage extends StatefulWidget {
  const DiscoverPage({
    super.key,
    required this.discoverController,
    required this.savedController,
    required this.onToggleTheme,
    required this.onOpenGallery,
  });

  final DiscoverController discoverController;
  final SavedController savedController;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenGallery;

  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return ListenableBuilder(
      listenable: Listenable.merge([
        widget.discoverController,
        widget.savedController,
      ]),
      builder: (context, _) {
        final controller = widget.discoverController;
        final saved = widget.savedController;
        final events = controller.events;

        return Scaffold(
          appBar: AppBar(
            titleSpacing: AppSpacing.md,
            title: Row(
              children: [
                Text(
                  'TechEv',
                  style: context.text.screenTitle.copyWith(
                    color: colors.brandPrimary,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                GestureDetector(
                  onTap: controller.cycleCity,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xs,
                      vertical: AppSpacing.xxs,
                    ),
                    decoration: BoxDecoration(
                      color: colors.bgSurfaceSubtle,
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: colors.brandPrimary,
                        ),
                        const SizedBox(width: AppSpacing.xxs),
                        Text(
                          controller.selectedCity,
                          style: context.text.badge.copyWith(
                            color: colors.textPrimary,
                          ),
                        ),
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 16,
                          color: colors.textSecondary,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                tooltip: 'Design System Gallery',
                onPressed: widget.onOpenGallery,
                icon: const Icon(Icons.palette_outlined),
              ),
              IconButton(
                tooltip: 'Toggle Light / Dark theme',
                onPressed: widget.onToggleTheme,
                icon: Icon(
                  context.isDark
                      ? Icons.light_mode_outlined
                      : Icons.dark_mode_outlined,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
            ],
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.xs,
                  AppSpacing.md,
                  AppSpacing.sm,
                ),
                child: AppSearchBar(
                  controller: _searchController,
                  onChanged: controller.updateSearchQuery,
                ),
              ),
              SizedBox(
                height: AppSizes.chipHeight,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  scrollDirection: Axis.horizontal,
                  itemCount: EventCategory.values.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(width: AppSpacing.xs),
                  itemBuilder: (context, index) {
                    final category = EventCategory.values[index];
                    return CategoryChip(
                      label: EventUiMapper.categoryLabel(category),
                      icon: EventUiMapper.categoryIcon(category),
                      selected: controller.selectedCategory == category,
                      onTap: () => controller.selectCategory(category),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Upcoming Tech Events',
                      style: context.text.sectionTitle,
                    ),
                    Text(
                      '${events.length} found',
                      style: context.text.meta.copyWith(color: colors.textMuted),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Expanded(
                child: events.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.xl),
                          child: AppCard(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.search_off_rounded,
                                  size: 32,
                                  color: colors.textMuted,
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                Text(
                                  'No matching events',
                                  style: context.text.cardTitle,
                                ),
                                const SizedBox(height: AppSpacing.xxs),
                                Text(
                                  'Try another category or switch location to All Ethiopia.',
                                  style: context.text.body,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          0,
                          AppSpacing.md,
                          AppSpacing.xl,
                        ),
                        itemCount: events.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: AppSpacing.sm),
                        itemBuilder: (context, index) {
                          final event = events[index];
                          return EventListCard(
                            title: event.title,
                            dateLabel: event.dateLabel,
                            locationOrHostLabel: event.locationSummary,
                            formatLabel:
                                EventUiMapper.formatLabel(event.format),
                            formatTone: EventUiMapper.formatTone(event.format),
                            priceLabel: event.priceLabel,
                            isFree: event.isFree,
                            deadlineLabel: event.deadlineLabel,
                            categoryIcon:
                                EventUiMapper.categoryIcon(event.category),
                            isSaved: saved.isSaved(event.id),
                            onToggleSave: () => saved.toggle(event.id),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => EventDetailPage(
                                    event: event,
                                    savedController: saved,
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
