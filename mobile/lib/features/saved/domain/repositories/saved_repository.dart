import 'package:techev/core/usecase/usecase.dart';

/// Pure domain contract for persisting saved event IDs.
abstract interface class SavedRepository {
  Future<Result<Set<String>>> getSavedIds();

  Future<Result<Set<String>>> toggleSaved(String eventId);
}
