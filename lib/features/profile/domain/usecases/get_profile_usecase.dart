import '../../../../core/network/api_result.dart';
import '../entities/user_profile.dart';
import '../repositories/profile_repository.dart';

class GetProfileUseCase {
  final ProfileRepository repository;

  GetProfileUseCase(this.repository);

  Future<ApiResult<UserProfile>> call(String userId) {
    return repository.getProfile(userId);
  }
}
