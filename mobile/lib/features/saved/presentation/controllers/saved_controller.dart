import 'package:flutter/foundation.dart';
import 'package:techev/core/usecase/usecase.dart';
import 'package:techev/features/saved/domain/usecases/get_saved_event_ids.dart';
import 'package:techev/features/saved/domain/usecases/toggle_saved_event.dart';

/// Presentation state controller for saved event bookmarks.
class SavedController extends ChangeNotifier {
  SavedController({
    required GetSavedEventIds getSavedEventIds,
    required ToggleSavedEvent toggleSavedEvent,
  })  : _getSavedEventIds = getSavedEventIds,
        _toggleSavedEvent = toggleSavedEvent;

  final GetSavedEventIds _getSavedEventIds;
  final ToggleSavedEvent _toggleSavedEvent;

  Set<String> _savedIds = <String>{};
  Set<String> get savedIds => _savedIds;

  bool isSaved(String eventId) => _savedIds.contains(eventId);

  Future<void> load() async {
    final result = await _getSavedEventIds(const NoParams());
    if (result case Success<Set<String>>(data: final ids)) {
      _savedIds = ids;
      notifyListeners();
    }
  }

  Future<void> toggle(String eventId) async {
    final result = await _toggleSavedEvent(eventId);
    if (result case Success<Set<String>>(data: final ids)) {
      _savedIds = ids;
      notifyListeners();
    }
  }
}
