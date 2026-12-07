import 'package:techev/core/error/failures.dart';
import 'package:techev/core/usecase/usecase.dart';
import 'package:techev/features/events/data/datasources/event_local_datasource.dart';
import 'package:techev/features/events/domain/entities/tech_event.dart';
import 'package:techev/features/events/domain/repositories/event_repository.dart';

class EventRepositoryImpl implements EventRepository {
  const EventRepositoryImpl(this._localDataSource);

  final EventLocalDataSource _localDataSource;

  @override
  Future<Result<List<TechEvent>>> getEvents(EventFilterQuery query) async {
    try {
      final dtos = await _localDataSource.fetchEvents();
      final needle = query.searchQuery.trim().toLowerCase();

      final filtered = dtos.map((dto) => dto.toEntity()).where((event) {
        final matchesCategory = query.category == EventCategory.all ||
            event.category == query.category;
        final matchesCity = query.cityFilter == 'All Ethiopia' ||
            (query.cityFilter == 'Online' &&
                event.format == EventFormat.online) ||
            event.city == query.cityFilter ||
            event.format == EventFormat.online;
        final matchesQuery = needle.isEmpty ||
            event.title.toLowerCase().contains(needle) ||
            event.organizerName.toLowerCase().contains(needle) ||
            event.venueName.toLowerCase().contains(needle);
        return matchesCategory && matchesCity && matchesQuery;
      }).toList(growable: false);

      return Success<List<TechEvent>>(filtered);
    } catch (_) {
      return const FailureResult<List<TechEvent>>(
        CacheFailure('Could not load tech events.'),
      );
    }
  }

  @override
  Future<Result<TechEvent>> getEventById(String id) async {
    try {
      final dtos = await _localDataSource.fetchEvents();
      for (final dto in dtos) {
        if (dto.id == id) {
          return Success<TechEvent>(dto.toEntity());
        }
      }
      return const FailureResult<TechEvent>(
        NotFoundFailure('Event not found.'),
      );
    } catch (_) {
      return const FailureResult<TechEvent>(
        CacheFailure('Could not load event details.'),
      );
    }
  }
}
