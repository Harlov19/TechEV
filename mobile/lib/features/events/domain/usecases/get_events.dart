import 'package:techev/core/usecase/usecase.dart';
import 'package:techev/features/events/domain/entities/tech_event.dart';
import 'package:techev/features/events/domain/repositories/event_repository.dart';

class GetEvents implements UseCase<List<TechEvent>, EventFilterQuery> {
  const GetEvents(this._repository);

  final EventRepository _repository;

  @override
  Future<Result<List<TechEvent>>> call(EventFilterQuery params) {
    return _repository.getEvents(params);
  }
}
