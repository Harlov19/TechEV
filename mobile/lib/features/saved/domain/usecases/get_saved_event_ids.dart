import 'package:techev/core/usecase/usecase.dart';
import 'package:techev/features/saved/domain/repositories/saved_repository.dart';

class GetSavedEventIds implements UseCase<Set<String>, NoParams> {
  const GetSavedEventIds(this._repository);

  final SavedRepository _repository;

  @override
  Future<Result<Set<String>>> call(NoParams params) {
    return _repository.getSavedIds();
  }
}
