import '../../../../core/error/failures.dart';
import '../../../../core/network/api_result.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  Future<ApiResult<User>> login(String email, String password);
  Future<ApiResult<User>> signup(String email, String password, String name);
  Future<ApiResult<void>> logout();
  Future<ApiResult<User>> getCurrentUser();
  Future<ApiResult<User>> socialLogin(String provider);
}
