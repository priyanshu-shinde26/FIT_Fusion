import 'package:equatable/equatable.dart';

class FitnessStats extends Equatable {
  final int steps;
  final int calories;
  final int activeMinutes;
  final int waterIntake; // in ml
  final int stepGoal;
  final List<int> weeklySteps; // For charts

  const FitnessStats({
    required this.steps,
    required this.calories,
    required this.activeMinutes,
    this.waterIntake = 0,
    this.stepGoal = 10000,
    this.weeklySteps = const [0, 0, 0, 0, 0, 0, 0],
  });

  @override
  List<Object?> get props => [steps, calories, activeMinutes, waterIntake, stepGoal, weeklySteps];
}
