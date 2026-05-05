import '../../../../core/network/api_result.dart';
import '../entities/user_profile.dart';
import '../repositories/profile_repository.dart';

class SaveProfileUseCase {
  final ProfileRepository repository;

  SaveProfileUseCase(this.repository);

  Future<ApiResult<UserProfile>> call(UserProfile profile) {
    return repository.saveProfile(profile);
  }
}
