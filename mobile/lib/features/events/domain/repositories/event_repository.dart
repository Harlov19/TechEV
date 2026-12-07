import 'package:techev/core/usecase/usecase.dart';
import 'package:techev/features/events/domain/entities/tech_event.dart';

class EventFilterQuery {
  const EventFilterQuery({
    this.category = EventCategory.all,
    this.cityFilter = 'Addis Ababa',
    this.searchQuery = '',
  });

  final EventCategory category;
  final String cityFilter;
  final String searchQuery;
}

/// Domain repository contract for discovering and inspecting tech events.
abstract interface class EventRepository {
  Future<Result<List<TechEvent>>> getEvents(EventFilterQuery query);

  Future<Result<TechEvent>> getEventById(String id);
}
