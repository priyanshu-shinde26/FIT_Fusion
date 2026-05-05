import 'package:flutter/material.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/event.dart';
import '../../domain/usecases/get_events_usecase.dart';

class EventProvider extends ChangeNotifier {
  final GetEventsUseCase getEventsUseCase;

  EventProvider({required this.getEventsUseCase});

  List<Event> _events = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Event> get events => _events;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchEvents() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await getEventsUseCase(NoParams());
    
    _isLoading = false;
    if (result.isSuccess) {
      _events = result.data ?? [];
    } else {
      _errorMessage = result.failure?.message ?? 'Failed to load events';
    }
    notifyListeners();
  }
}
