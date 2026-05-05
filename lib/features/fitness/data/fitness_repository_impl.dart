import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hive_flutter/hive_flutter.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/api_result.dart';
import '../domain/entities/fitness_stats.dart';
import '../domain/repositories/fitness_repository.dart';

class FitnessRepositoryImpl implements FitnessRepository {
  static const String _boxName = 'fitness_box';

  @override
  Future<ApiResult<FitnessStats>> getDailyStats() async {
    try {
      final box = await Hive.openBox(_boxName);
      // provide mock default values if first time
      final steps = box.get('steps', defaultValue: 3450) as int;
      final calories = box.get('calories', defaultValue: 1200) as int;
      final activeMinutes = box.get('activeMinutes', defaultValue: 45) as int;
      final waterIntake = box.get('waterIntake', defaultValue: 1200) as int;
      
      // Mock weekly data for the chart
      final weeklySteps = [4000, 5000, 3000, 7000, 4500, 8000, steps];

      return ApiResult.success(FitnessStats(
        steps: steps,
        calories: calories,
        activeMinutes: activeMinutes,
        waterIntake: waterIntake,
        stepGoal: 10000,
        weeklySteps: weeklySteps,
      ));
    } catch (e) {
      return ApiResult.failure(CacheFailure(e.toString()));
    }
  }

  @override
  Future<ApiResult<void>> updateSteps(int steps) async {
    try {
      final box = await Hive.openBox(_boxName);
      final currentSteps = box.get('steps', defaultValue: 3450) as int;
      await box.put('steps', currentSteps + steps);
      await box.put('calories', ((currentSteps + steps) * 0.04).toInt());
      return ApiResult.success(null);
    } catch (e) {
      return ApiResult.failure(CacheFailure(e.toString()));
    }
  }

  @override
  Future<ApiResult<String>> getMotivationalQuote() async {
    // Return a mock quote immediately to prevent long delays and CORS issues
    final quotes = [
      '"The only bad workout is the one that didn\'t happen." - Unknown',
      '"What seems impossible today will one day become your warm-up." - Unknown',
      '"Don\'t stop when you\'re tired. Stop when you\'re done." - David Goggins',
      '"It never gets easier, you just get stronger." - Greg LeMond'
    ];
    quotes.shuffle();
    return ApiResult.success(quotes.first);
  }
}
