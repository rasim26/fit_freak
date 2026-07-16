enum FitnessGoal { muscleGain, fatLoss, generalFitness, strength }

enum ExperienceLevel { beginner, intermediate, advanced }

enum TargetFocus { fullBody, chest, back, legs, arms, shoulders, core }

class UserProfile {
  UserProfile({
    required this.name,
    required this.age,
    required this.heightCm,
    required this.weightKg,
    required this.goal,
    required this.experienceLevel,
    required this.daysPerWeek,
    required this.hasGymAccess,
    required this.targetFocus,
  });

  final String name;
  final int age;
  final double heightCm;
  final double weightKg;
  final FitnessGoal goal;
  final ExperienceLevel experienceLevel;
  final int daysPerWeek;
  final bool hasGymAccess;
  final TargetFocus targetFocus;

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      name: json['name'] as String,
      age: json['age'] as int,
      heightCm: (json['heightCm'] as num).toDouble(),
      weightKg: (json['weightKg'] as num).toDouble(),
      goal: FitnessGoal.values.firstWhere(
        (value) => value.name == json['goal'] as String,
        orElse: () => FitnessGoal.generalFitness,
      ),
      experienceLevel: ExperienceLevel.values.firstWhere(
        (value) => value.name == json['experienceLevel'] as String,
        orElse: () => ExperienceLevel.beginner,
      ),
      daysPerWeek: json['daysPerWeek'] as int,
      hasGymAccess: json['hasGymAccess'] as bool,
      targetFocus: TargetFocus.values.firstWhere(
        (value) => value.name == json['targetFocus'] as String?,
        orElse: () => TargetFocus.fullBody,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'age': age,
      'heightCm': heightCm,
      'weightKg': weightKg,
      'goal': goal.name,
      'experienceLevel': experienceLevel.name,
      'daysPerWeek': daysPerWeek,
      'hasGymAccess': hasGymAccess,
      'targetFocus': targetFocus.name,
    };
  }
}
