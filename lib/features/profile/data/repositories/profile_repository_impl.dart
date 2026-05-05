import 'dart:io';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/api_result.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final FirebaseDatabase database;
  final FirebaseStorage storage;

  ProfileRepositoryImpl({
    required this.database,
    required this.storage,
  });

  @override
  Future<ApiResult<UserProfile>> getProfile(String userId) async {
    try {
      final snapshot = await database.ref().child('users/$userId').get();
      if (snapshot.exists && snapshot.value != null) {
        final data = Map<String, dynamic>.from(snapshot.value as Map);
        final profile = UserProfile(
          id: userId,
          profilePictureUrl: data['profilePictureUrl'],
          age: data['age'],
          weight: data['weight'] != null ? (data['weight'] as num).toDouble() : null,
          height: data['height'] != null ? (data['height'] as num).toDouble() : null,
          fitnessGoal: data['fitnessGoal'],
          fitnessPreferences: data['fitnessPreferences'] != null 
            ? List<String>.from(data['fitnessPreferences']) 
            : [],
        );
        return ApiResult.success(profile);
      } else {
        // Return a fresh profile object to be saved later if user doesn't exist
        return ApiResult.success(UserProfile(id: userId));
      }
    } catch (e) {
      return ApiResult.failure(ServerFailure(e.toString()));
    }
  }

  @override
  Future<ApiResult<UserProfile>> saveProfile(UserProfile profile) async {
    try {
      final data = {
        'profilePictureUrl': profile.profilePictureUrl,
        'age': profile.age,
        'weight': profile.weight,
        'height': profile.height,
        'fitnessGoal': profile.fitnessGoal,
        'fitnessPreferences': profile.fitnessPreferences,
        'updatedAt': DateTime.now().toIso8601String(),
      };
      
      await database.ref().child('users/${profile.id}').update(data);
      return ApiResult.success(profile);
    } catch (e) {
      return ApiResult.failure(ServerFailure(e.toString()));
    }
  }

  @override
  Future<ApiResult<String>> uploadProfilePicture(String userId, File imageFile) async {
    try {
      final ref = storage.ref().child('profile_pictures').child('$userId.jpg');
      await ref.putFile(imageFile);
      final downloadUrl = await ref.getDownloadURL();
      return ApiResult.success(downloadUrl);
    } catch (e) {
      return ApiResult.failure(ServerFailure(e.toString()));
    }
  }
}
