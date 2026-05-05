import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class SignupParams {
  final String email;
  final String password;
  final String name;

  SignupParams({required this.email, required this.password, required this.name});
}

class SignupUseCase implements UseCase<ApiResult<User>, SignupParams> {
  final AuthRepository repository;

  SignupUseCase(this.repository);

  @override
  Future<ApiResult<User>> call(SignupParams params) {
    return repository.signup(params.email, params.password, params.name);
  }
}
