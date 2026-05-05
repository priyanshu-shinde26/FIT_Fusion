import 'dart:io';
import 'package:flutter/material.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/usecases/get_profile_usecase.dart';
import '../../domain/usecases/save_profile_usecase.dart';
import '../../domain/usecases/upload_profile_picture_usecase.dart';

class ProfileProvider extends ChangeNotifier {
  final GetProfileUseCase getProfileUseCase;
  final SaveProfileUseCase saveProfileUseCase;
  final UploadProfilePictureUseCase uploadProfilePictureUseCase;

  ProfileProvider({
    required this.getProfileUseCase,
    required this.saveProfileUseCase,
    required this.uploadProfilePictureUseCase,
  });

  UserProfile? _profile;
  UserProfile? get profile => _profile;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  Future<void> loadProfile(String userId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await getProfileUseCase(userId);
    if (result.isSuccess) {
      _profile = result.data;
    } else {
      _error = result.failure?.message;
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> updateProfile(UserProfile newProfile) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await saveProfileUseCase(newProfile);
    bool success = false;
    if (result.isSuccess) {
      _profile = result.data;
      success = true;
    } else {
      _error = result.failure?.message;
    }

    _isLoading = false;
    notifyListeners();
    return success;
  }

  Future<bool> uploadProfilePicture(String userId, File imageFile) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await uploadProfilePictureUseCase(userId, imageFile);
    bool success = false;
    if (result.isSuccess) {
      if (_profile != null) {
        final updatedProfile = _profile!.copyWith(profilePictureUrl: result.data);
        success = await updateProfile(updatedProfile);
      }
    } else {
      _error = result.failure?.message;
      _isLoading = false;
      notifyListeners();
    }

    return success;
  }
}
