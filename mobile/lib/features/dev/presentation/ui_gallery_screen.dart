import 'package:flutter/material.dart';
import 'package:techev/core/theme/app_theme.dart';
import 'package:techev/core/theme/tokens.dart';
import 'package:techev/core/ui/ui.dart';
import 'package:techev/features/events/domain/entities/tech_event.dart';
import 'package:techev/features/events/presentation/mappers/event_ui_mapper.dart';

/// Interactive reference gallery showcasing every token and primitive
/// in Light and Dark themes.
class UiGalleryScreen extends StatefulWidget {
  const UiGalleryScreen({
    super.key,
    required this.onToggleTheme,
  });

  final VoidCallback onToggleTheme;

  @override
  State<UiGalleryScreen> createState() => _UiGalleryScreenState();
}

class _UiGalleryScreenState extends State<UiGalleryScreen> {
  final TextEditingController _searchController = TextEditingController();
  EventCategory _selected = EventCategory.aiMl;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Design System Gallery'),
        actions: [
          IconButton(
            tooltip: 'Toggle Light / Dark',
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
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Text('Typography Scale', style: context.text.sectionTitle),
          const SizedBox(height: AppSpacing.xs),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Display Title (24)', style: context.text.displayTitle),
                const SizedBox(height: AppSpacing.xxs),
                Text('Screen Title (20)', style: context.text.screenTitle),
                const SizedBox(height: AppSpacing.xxs),
                Text('Section Title (16)', style: context.text.sectionTitle),
                const SizedBox(height: AppSpacing.xxs),
                Text('Card Title (15)', style: context.text.cardTitle),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  'Body Copy (14) — High-clarity neutral copy with generous line height.',
                  style: context.text.body,
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  'Meta Label (13) · Sat, Dec 19 · 9:00 AM',
                  style: context.text.meta,
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text('Badge Text (11)', style: context.text.badge),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Semantic Pills', style: context.text.sectionTitle),
          const SizedBox(height: AppSpacing.xs),
          const AppCard(
            child: Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: [
                StatusPill(label: 'Free', tone: StatusPillTone.free),
                StatusPill(label: 'Online', tone: StatusPillTone.online),
                StatusPill(label: 'In-Person', tone: StatusPillTone.physical),
                StatusPill(label: 'Closes in 2d', tone: StatusPillTone.urgent),
                StatusPill(label: '350 ETB', tone: StatusPillTone.neutral),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Search & Category Chips', style: context.text.sectionTitle),
          const SizedBox(height: AppSpacing.xs),
          AppSearchBar(controller: _searchController),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: EventCategory.values.take(4).map((cat) {
              return CategoryChip(
                label: EventUiMapper.categoryLabel(cat),
                icon: EventUiMapper.categoryIcon(cat),
                selected: _selected == cat,
                onTap: () => setState(() => _selected = cat),
              );
            }).toList(),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Luma Metadata & Organizer Rows',
              style: context.text.sectionTitle),
          const SizedBox(height: AppSpacing.xs),
          AppCard(
            child: Column(
              children: [
                const OrganizerRow(
                  name: 'GDG Addis',
                  isVerified: true,
                  subtitle: 'Verified Tech Community',
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
                  child: Divider(),
                ),
                const IconInfoRow(
                  icon: Icons.calendar_today_rounded,
                  title: 'Saturday, Dec 19 · 9:00 AM',
                  subtitle: '9:00 AM – 6:00 PM EAT',
                  highlightTitle: true,
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
                  child: Divider(),
                ),
                IconInfoRow(
                  icon: Icons.location_on_outlined,
                  title: 'Iceaddis Innovation Hub',
                  subtitle: 'Bole, Addis Ababa',
                  trailing: Icon(
                    Icons.chevron_right_rounded,
                    color: colors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Event List Card', style: context.text.sectionTitle),
          const SizedBox(height: AppSpacing.xs),
          EventListCard(
            title: 'Addis AI Builders Hackathon 2026',
            dateLabel: 'Sat, Dec 19 · 9:00 AM',
            locationOrHostLabel: 'Bole, Addis Ababa · Iceaddis Innovation Hub',
            formatLabel: EventUiMapper.formatLabel(EventFormat.inPerson),
            formatTone: EventUiMapper.formatTone(EventFormat.inPerson),
            priceLabel: 'Free',
            isFree: true,
            deadlineLabel: 'Closes Dec 15',
            categoryIcon: EventUiMapper.categoryIcon(EventCategory.hackathons),
            isSaved: true,
            onToggleSave: () {},
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Buttons', style: context.text.sectionTitle),
          const SizedBox(height: AppSpacing.xs),
          AppPrimaryButton(
            label: 'Register for Event',
            icon: Icons.open_in_new_rounded,
            onPressed: () {},
          ),
          const SizedBox(height: AppSpacing.xs),
          AppSecondaryButton(
            label: 'Verify Original Announcement',
            icon: Icons.link_rounded,
            onPressed: () {},
          ),
          const SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }
}
