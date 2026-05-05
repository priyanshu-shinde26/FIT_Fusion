import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/fitness_stats.dart';
import '../repositories/fitness_repository.dart';

class GetFitnessStatsUseCase implements UseCase<ApiResult<FitnessStats>, NoParams> {
  final FitnessRepository repository;

  GetFitnessStatsUseCase(this.repository);

  @override
  Future<ApiResult<FitnessStats>> call(NoParams params) {
    return repository.getDailyStats();
  }
}
