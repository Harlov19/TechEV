abstract interface class SavedLocalDataSource {
  Future<Set<String>> readSavedIds();

  Future<Set<String>> writeSavedIds(Set<String> ids);
}

class InMemorySavedLocalDataSource implements SavedLocalDataSource {
  InMemorySavedLocalDataSource({Set<String>? initialIds})
      : _ids = Set<String>.from(initialIds ?? const {'evt-1'});

  final Set<String> _ids;

  @override
  Future<Set<String>> readSavedIds() async => Set<String>.unmodifiable(_ids);

  @override
  Future<Set<String>> writeSavedIds(Set<String> ids) async {
    _ids
      ..clear()
      ..addAll(ids);
    return Set<String>.unmodifiable(_ids);
  }
}
