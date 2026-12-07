import 'package:techev/core/usecase/usecase.dart';
import 'package:techev/features/events/domain/entities/tech_event.dart';
import 'package:techev/features/events/domain/repositories/event_repository.dart';

class GetEventById implements UseCase<TechEvent, String> {
  const GetEventById(this._repository);

  final EventRepository _repository;

  @override
  Future<Result<TechEvent>> call(String id) {
    return _repository.getEventById(id);
  }
}
