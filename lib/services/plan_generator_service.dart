import 'package:fit_freak/models/user_profile.dart';
import 'package:fit_freak/models/workout_plan.dart';

/// Generates a simple workout plan from the user's profile.
class PlanGeneratorService {
  WorkoutPlan generatePlan(UserProfile profile) {
    final trainingType = _trainingType(profile.goal);
    final experienceLabel = _experienceLabel(profile.experienceLevel);

    return WorkoutPlan(
      workouts: List<String>.generate(
        profile.daysPerWeek,
        (index) => '$trainingType ${index + 1} ($experienceLabel)',
      ),
    );
  }

  String _trainingType(FitnessGoal goal) {
    switch (goal) {
      case FitnessGoal.muscleGain:
        return 'Muscle gain workout';
      case FitnessGoal.fatLoss:
        return 'Fat loss workout';
      case FitnessGoal.generalFitness:
        return 'General fitness workout';
      case FitnessGoal.strength:
        return 'Strength workout';
    }
  }

  String _experienceLabel(ExperienceLevel experienceLevel) {
    switch (experienceLevel) {
      case ExperienceLevel.beginner:
        return 'Beginner';
      case ExperienceLevel.intermediate:
        return 'Intermediate';
      case ExperienceLevel.advanced:
        return 'Advanced';
    }
  }
}
