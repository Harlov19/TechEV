import 'package:techev/features/events/data/datasources/event_local_datasource.dart';
import 'package:techev/features/events/data/repositories/event_repository_impl.dart';
import 'package:techev/features/events/domain/repositories/event_repository.dart';
import 'package:techev/features/events/domain/usecases/get_event_by_id.dart';
import 'package:techev/features/events/domain/usecases/get_events.dart';
import 'package:techev/features/events/presentation/controllers/discover_controller.dart';
import 'package:techev/features/saved/data/datasources/saved_local_datasource.dart';
import 'package:techev/features/saved/data/repositories/saved_repository_impl.dart';
import 'package:techev/features/saved/domain/repositories/saved_repository.dart';
import 'package:techev/features/saved/domain/usecases/get_saved_event_ids.dart';
import 'package:techev/features/saved/domain/usecases/toggle_saved_event.dart';
import 'package:techev/features/saved/presentation/controllers/saved_controller.dart';

/// Composition root wiring data sources, repositories, use cases, and controllers.
class AppDependencies {
  AppDependencies._({
    required this.getEvents,
    required this.getEventById,
    required this.discoverController,
    required this.savedController,
  });

  factory AppDependencies.create() {
    // Data sources
    const EventLocalDataSource eventLocalDataSource =
        SeedEventLocalDataSource();
    final SavedLocalDataSource savedLocalDataSource =
        InMemorySavedLocalDataSource();

    // Repositories
    final EventRepository eventRepository =
        EventRepositoryImpl(eventLocalDataSource);
    final SavedRepository savedRepository =
        SavedRepositoryImpl(savedLocalDataSource);

    // Use cases
    final getEvents = GetEvents(eventRepository);
    final getEventById = GetEventById(eventRepository);
    final getSavedEventIds = GetSavedEventIds(savedRepository);
    final toggleSavedEvent = ToggleSavedEvent(savedRepository);

    // Controllers
    final discoverController = DiscoverController(getEvents: getEvents)..load();
    final savedController = SavedController(
      getSavedEventIds: getSavedEventIds,
      toggleSavedEvent: toggleSavedEvent,
    )..load();

    return AppDependencies._(
      getEvents: getEvents,
      getEventById: getEventById,
      discoverController: discoverController,
      savedController: savedController,
    );
  }

  final GetEvents getEvents;
  final GetEventById getEventById;
  final DiscoverController discoverController;
  final SavedController savedController;

  void dispose() {
    discoverController.dispose();
    savedController.dispose();
  }
}
