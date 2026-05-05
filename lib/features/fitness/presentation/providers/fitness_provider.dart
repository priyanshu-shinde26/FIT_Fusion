import 'package:flutter/material.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/fitness_stats.dart';
import '../../domain/usecases/get_fitness_stats_usecase.dart';
import '../../domain/usecases/get_motivational_quote_usecase.dart';

class FitnessProvider extends ChangeNotifier {
  final GetFitnessStatsUseCase getFitnessStatsUseCase;
  final GetMotivationalQuoteUseCase getMotivationalQuoteUseCase;

  FitnessProvider({
    required this.getFitnessStatsUseCase,
    required this.getMotivationalQuoteUseCase,
  });

  FitnessStats? _stats;
  String? _quote;
  bool _isLoading = false;

  FitnessStats? get stats => _stats;
  String? get quote => _quote;
  bool get isLoading => _isLoading;

  Future<void> fetchStats() async {
    _isLoading = true;
    notifyListeners();

    final result = await getFitnessStatsUseCase(NoParams());
    if (result.isSuccess) {
      _stats = result.data;
    }

    final quoteResult = await getMotivationalQuoteUseCase(NoParams());
    if (quoteResult.isSuccess) {
      _quote = quoteResult.data;
    }
    
    _isLoading = false;
    notifyListeners();
  }
}
