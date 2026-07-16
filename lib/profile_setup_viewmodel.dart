import 'package:flutter/foundation.dart';

import 'package:fit_freak/models/user_profile.dart';
import 'package:fit_freak/services/user_profile_service.dart';
import 'package:fit_freak/services/workout_plan_service.dart';
import 'package:fit_freak/services/plan_generator_service.dart';

/// Drives the onboarding form: collects profile fields, validates,
/// then on submit saves the profile AND generates+saves the initial
/// plan in one flow — so the user lands on a populated Plan screen
/// immediately after finishing setup.
class ProfileSetupViewModel extends ChangeNotifier {
  ProfileSetupViewModel({
    required UserProfileService profileService,
    required WorkoutPlanService planService,
    required PlanGeneratorService planGenerator,
    required String uid,
  }) : _profileService = profileService,
       _planService = planService,
       _planGenerator = planGenerator,
       _uid = uid;

  final UserProfileService _profileService;
  final WorkoutPlanService _planService;
  final PlanGeneratorService _planGenerator;
  final String _uid;

  // Form fields — plain mutable state, this is a single-screen form
  String name = 'Quick User';
  int? age = 25;
  double? heightCm = 175.0;
  double? weightKg = 70.0;
  FitnessGoal goal = FitnessGoal.generalFitness;
  ExperienceLevel experienceLevel = ExperienceLevel.beginner;
  int daysPerWeek = 3;
  bool hasGymAccess = true;
  TargetFocus targetFocus = TargetFocus.fullBody;

  bool _isSubmitting = false;
  bool get isSubmitting => _isSubmitting;

  String? _error;
  String? get error => _error;

  void updateName(String value) {
    name = value;
    notifyListeners();
  }

  void updateAge(String value) {
    age = int.tryParse(value);
    notifyListeners();
  }

  void updateHeight(String value) {
    heightCm = double.tryParse(value);
    notifyListeners();
  }

  void updateWeight(String value) {
    weightKg = double.tryParse(value);
    notifyListeners();
  }

  void updateGoal(FitnessGoal value) {
    goal = value;
    notifyListeners();
  }

  void updateExperience(ExperienceLevel value) {
    experienceLevel = value;
    notifyListeners();
  }

  void updateDaysPerWeek(int value) {
    daysPerWeek = value;
    notifyListeners();
  }

  void updateGymAccess(bool value) {
    hasGymAccess = value;
    notifyListeners();
  }

  void updateTargetFocus(TargetFocus value) {
    targetFocus = value;
    notifyListeners();
  }

  String? validate() {
    if (name.trim().isEmpty) {
      name = 'Quick User';
    }
    return null;
  }

  /// Saves the profile, generates a plan from it, saves that too.
  /// Returns true on success so the UI knows to navigate forward.
  Future<bool> submit() async {
    final validationError = validate();
    if (validationError != null) {
      _error = validationError;
      notifyListeners();
      return false;
    }

    _isSubmitting = true;
    _error = null;
    notifyListeners();

    try {
      final profile = UserProfile(
        name: name.trim(),
        age: age!,
        heightCm: heightCm!,
        weightKg: weightKg!,
        goal: goal,
        experienceLevel: experienceLevel,
        daysPerWeek: daysPerWeek,
        hasGymAccess: hasGymAccess,
        targetFocus: targetFocus,
      );

      await _profileService.saveProfile(_uid, profile);

      final plan = _planGenerator.generatePlan(profile);
      await _planService.savePlan(_uid, plan);

      return true;
    } catch (e) {
      _error = 'Something went wrong saving your profile: $e';
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }
}
