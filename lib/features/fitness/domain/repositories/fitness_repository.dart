import '../../../../core/network/api_result.dart';
import '../entities/fitness_stats.dart';

abstract class FitnessRepository {
  Future<ApiResult<FitnessStats>> getDailyStats();
  Future<ApiResult<void>> updateSteps(int steps);
  Future<ApiResult<String>> getMotivationalQuote();
}
