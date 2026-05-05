import 'dart:io';
import '../../../../core/network/api_result.dart';
import '../repositories/profile_repository.dart';

class UploadProfilePictureUseCase {
  final ProfileRepository repository;

  UploadProfilePictureUseCase(this.repository);

  Future<ApiResult<String>> call(String userId, File imageFile) {
    return repository.uploadProfilePicture(userId, imageFile);
  }
}
