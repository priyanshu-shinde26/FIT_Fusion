import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class LogoutUseCase implements UseCase<ApiResult<void>, NoParams> {
  final AuthRepository repository;

  LogoutUseCase(this.repository);

  @override
  Future<ApiResult<void>> call(NoParams params) {
    return repository.logout();
  }
}
