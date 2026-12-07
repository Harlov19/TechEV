import 'package:flutter/foundation.dart';
import 'package:techev/core/usecase/usecase.dart';
import 'package:techev/features/events/domain/entities/tech_event.dart';
import 'package:techev/features/events/domain/repositories/event_repository.dart';
import 'package:techev/features/events/domain/usecases/get_events.dart';

/// Presentation controller managing Discover search and filter state via [GetEvents].
class DiscoverController extends ChangeNotifier {
  DiscoverController({required GetEvents getEvents}) : _getEvents = getEvents;

  final GetEvents _getEvents;

  static const List<String> availableCities = [
    'Addis Ababa',
    'All Ethiopia',
    'Online',
  ];

  EventCategory _selectedCategory = EventCategory.all;
  String _selectedCity = 'Addis Ababa';
  String _searchQuery = '';
  List<TechEvent> _events = const [];
  String? _errorMessage;
  bool _isLoading = false;

  EventCategory get selectedCategory => _selectedCategory;
  String get selectedCity => _selectedCity;
  String get searchQuery => _searchQuery;
  List<TechEvent> get events => _events;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;

  Future<void> load() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _getEvents(
      EventFilterQuery(
        category: _selectedCategory,
        cityFilter: _selectedCity,
        searchQuery: _searchQuery,
      ),
    );

    switch (result) {
      case Success<List<TechEvent>>(data: final items):
        _events = items;
      case FailureResult<List<TechEvent>>(failure: final failure):
        _errorMessage = failure.message;
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> selectCategory(EventCategory category) async {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    await load();
  }

  Future<void> cycleCity() async {
    final nextIndex =
        (availableCities.indexOf(_selectedCity) + 1) % availableCities.length;
    _selectedCity = availableCities[nextIndex];
    await load();
  }

  Future<void> updateSearchQuery(String query) async {
    if (_searchQuery == query) return;
    _searchQuery = query;
    await load();
  }
}
