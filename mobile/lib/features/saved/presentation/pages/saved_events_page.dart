import 'package:flutter/material.dart';
import 'package:techev/core/theme/app_theme.dart';
import 'package:techev/core/theme/tokens.dart';
import 'package:techev/core/ui/ui.dart';
import 'package:techev/core/usecase/usecase.dart';
import 'package:techev/features/events/domain/entities/tech_event.dart';
import 'package:techev/features/events/domain/repositories/event_repository.dart';
import 'package:techev/features/events/domain/usecases/get_events.dart';
import 'package:techev/features/events/presentation/mappers/event_ui_mapper.dart';
import 'package:techev/features/events/presentation/pages/event_detail_page.dart';
import 'package:techev/features/saved/presentation/controllers/saved_controller.dart';

class SavedEventsPage extends StatefulWidget {
  const SavedEventsPage({
    super.key,
    required this.getEvents,
    required this.savedController,
  });

  final GetEvents getEvents;
  final SavedController savedController;

  @override
  State<SavedEventsPage> createState() => _SavedEventsPageState();
}

class _SavedEventsPageState extends State<SavedEventsPage> {
  List<TechEvent> _allEvents = const [];

  @override
  void initState() {
    super.initState();
    _loadAllEvents();
  }

  Future<void> _loadAllEvents() async {
    final result = await widget.getEvents(
      const EventFilterQuery(cityFilter: 'All Ethiopia'),
    );
    if (!mounted) return;
    if (result case Success<List<TechEvent>>(data: final items)) {
      setState(() => _allEvents = items);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return ListenableBuilder(
      listenable: widget.savedController,
      builder: (context, _) {
        final savedEvents = _allEvents
            .where((event) => widget.savedController.isSaved(event.id))
            .toList(growable: false);

        return Scaffold(
          appBar: AppBar(
            title: const Text('Saved Events'),
          ),
          body: savedEvents.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: AppCard(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.bookmark_border_rounded,
                            size: 32,
                            color: colors.textMuted,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            'No saved events yet',
                            style: context.text.cardTitle,
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            'Bookmark events in Discover to track deadlines and reminders here.',
                            style: context.text.body,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  itemCount: savedEvents.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (context, index) {
                    final event = savedEvents[index];
                    return EventListCard(
                      title: event.title,
                      dateLabel: event.dateLabel,
                      locationOrHostLabel: event.locationSummary,
                      formatLabel: EventUiMapper.formatLabel(event.format),
                      formatTone: EventUiMapper.formatTone(event.format),
                      priceLabel: event.priceLabel,
                      isFree: event.isFree,
                      deadlineLabel: event.deadlineLabel,
                      categoryIcon: EventUiMapper.categoryIcon(event.category),
                      isSaved: true,
                      onToggleSave: () =>
                          widget.savedController.toggle(event.id),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => EventDetailPage(
                              event: event,
                              savedController: widget.savedController,
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
        );
      },
    );
  }
}
