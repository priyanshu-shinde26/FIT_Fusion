import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  final String id;
  final String? profilePictureUrl;
  final int? age;
  final double? weight; // in kg
  final double? height; // in cm
  final String? fitnessGoal;
  final List<String> fitnessPreferences;

  const UserProfile({
    required this.id,
    this.profilePictureUrl,
    this.age,
    this.weight,
    this.height,
    this.fitnessGoal,
    this.fitnessPreferences = const [],
  });

  double? get bmi {
    if (weight != null && height != null && height! > 0) {
      final heightInMeters = height! / 100;
      return weight! / (heightInMeters * heightInMeters);
    }
    return null;
  }

  UserProfile copyWith({
    String? id,
    String? profilePictureUrl,
    int? age,
    double? weight,
    double? height,
    String? fitnessGoal,
    List<String>? fitnessPreferences,
  }) {
    return UserProfile(
      id: id ?? this.id,
      profilePictureUrl: profilePictureUrl ?? this.profilePictureUrl,
      age: age ?? this.age,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      fitnessGoal: fitnessGoal ?? this.fitnessGoal,
      fitnessPreferences: fitnessPreferences ?? this.fitnessPreferences,
    );
  }

  @override
  List<Object?> get props => [
        id,
        profilePictureUrl,
        age,
        weight,
        height,
        fitnessGoal,
        fitnessPreferences,
      ];
}
