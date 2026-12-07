import 'package:techev/core/usecase/usecase.dart';
import 'package:techev/features/saved/domain/repositories/saved_repository.dart';

class ToggleSavedEvent implements UseCase<Set<String>, String> {
  const ToggleSavedEvent(this._repository);

  final SavedRepository _repository;

  @override
  Future<Result<Set<String>>> call(String eventId) {
    return _repository.toggleSaved(eventId);
  }
}
