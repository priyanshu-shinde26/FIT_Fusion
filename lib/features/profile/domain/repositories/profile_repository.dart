import 'dart:io';
import '../../../../core/network/api_result.dart';
import '../entities/user_profile.dart';

abstract class ProfileRepository {
  Future<ApiResult<UserProfile>> getProfile(String userId);
  Future<ApiResult<UserProfile>> saveProfile(UserProfile profile);
  Future<ApiResult<String>> uploadProfilePicture(String userId, File imageFile);
}
