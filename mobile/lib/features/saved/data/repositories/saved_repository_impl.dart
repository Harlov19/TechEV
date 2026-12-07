import 'package:techev/core/error/failures.dart';
import 'package:techev/core/usecase/usecase.dart';
import 'package:techev/features/saved/data/datasources/saved_local_datasource.dart';
import 'package:techev/features/saved/domain/repositories/saved_repository.dart';

class SavedRepositoryImpl implements SavedRepository {
  const SavedRepositoryImpl(this._localDataSource);

  final SavedLocalDataSource _localDataSource;

  @override
  Future<Result<Set<String>>> getSavedIds() async {
    try {
      final ids = await _localDataSource.readSavedIds();
      return Success<Set<String>>(ids);
    } catch (_) {
      return const FailureResult<Set<String>>(
        CacheFailure('Unable to load saved events.'),
      );
    }
  }

  @override
  Future<Result<Set<String>>> toggleSaved(String eventId) async {
    try {
      final current = Set<String>.from(await _localDataSource.readSavedIds());
      if (!current.remove(eventId)) {
        current.add(eventId);
      }
      final updated = await _localDataSource.writeSavedIds(current);
      return Success<Set<String>>(updated);
    } catch (_) {
      return const FailureResult<Set<String>>(
        CacheFailure('Unable to update saved events.'),
      );
    }
  }
}
