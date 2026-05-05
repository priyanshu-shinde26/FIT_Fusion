import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/fitness_repository.dart';

class GetMotivationalQuoteUseCase implements UseCase<ApiResult<String>, NoParams> {
  final FitnessRepository repository;

  GetMotivationalQuoteUseCase(this.repository);

  @override
  Future<ApiResult<String>> call(NoParams params) {
    return repository.getMotivationalQuote();
  }
}
