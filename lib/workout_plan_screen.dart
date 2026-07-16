import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fit_freak/models/user_profile.dart';
import 'package:fit_freak/models/workout_plan.dart';
import 'package:fit_freak/services/workout_plan_service.dart';
import 'package:fit_freak/excercise/excercise_service.dart';
import 'package:fit_freak/excercise/excercise_catalog_entry.dart';

class WorkoutPlanScreen extends StatelessWidget {
  final UserProfile profile;
  final String uid;

  const WorkoutPlanScreen({
    super.key,
    required this.profile,
    required this.uid,
  });

  List<ExerciseCatalogEntry> _getExercisesForSplit(UserProfile profile, int dayIndex) {
    final catalog = ExerciseCatalogService.instance.all;
    if (catalog.isEmpty) return [];

    // Filter based on gym access
    final allowedEquipment = profile.hasGymAccess
        ? [
            'barbell',
            'dumbbell',
            'machine',
            'cable',
            'body only',
            'none',
            'kettlebells',
            'bands',
            'e-z curl bar'
          ]
        : ['body only', 'none', 'bands'];

    var filtered = catalog
        .where((e) => allowedEquipment.contains(e.equipment.toLowerCase()))
        .toList();

    final focus = profile.targetFocus;
    if (focus != TargetFocus.fullBody) {
      filtered = filtered.where((e) {
        final muscles = e.primaryMuscles.map((m) => m.toLowerCase()).toList();
        switch (focus) {
          case TargetFocus.chest:
            return muscles.contains('chest');
          case TargetFocus.back:
            return muscles.contains('lats') ||
                muscles.contains('middle back') ||
                muscles.contains('lower back');
          case TargetFocus.legs:
            return muscles.contains('quadriceps') ||
                muscles.contains('hamstrings') ||
                muscles.contains('glutes') ||
                muscles.contains('calves');
          case TargetFocus.arms:
            return muscles.contains('biceps') ||
                muscles.contains('triceps') ||
                muscles.contains('forearms');
          case TargetFocus.shoulders:
            return muscles.contains('shoulders') || muscles.contains('traps');
          case TargetFocus.core:
            return muscles.contains('abdominals');
          default:
            return true;
        }
      }).toList();
    } else {
      final splitIndex = dayIndex % 3;
      if (profile.goal == FitnessGoal.fatLoss ||
          profile.goal == FitnessGoal.generalFitness) {
        if (splitIndex == 0) {
          filtered = filtered
              .where((e) => e.category == 'cardio' || e.category == 'stretching')
              .toList();
        } else {
          filtered = filtered.where((e) => e.category == 'strength').toList();
        }
      } else {
        filtered = filtered
            .where((e) =>
                e.category == 'strength' || e.category == 'powerlifting')
            .toList();
      }

      // Segment by target muscles for realism
      if (splitIndex == 0) {
        // Push & Cardio
        filtered = filtered
            .where((e) =>
                e.primaryMuscles.contains('chest') ||
                e.primaryMuscles.contains('shoulders') ||
                e.primaryMuscles.contains('triceps') ||
                e.category == 'cardio')
            .toList();
      } else if (splitIndex == 1) {
        // Lower body & Core
        filtered = filtered
            .where((e) =>
                e.primaryMuscles.contains('quadriceps') ||
                e.primaryMuscles.contains('hamstrings') ||
                e.primaryMuscles.contains('glutes') ||
                e.primaryMuscles.contains('abdominals'))
            .toList();
      } else if (splitIndex == 2) {
        // Pull
        filtered = filtered
            .where((e) =>
                e.primaryMuscles.contains('lats') ||
                e.primaryMuscles.contains('middle back') ||
                e.primaryMuscles.contains('biceps'))
            .toList();
      }
    }

    if (filtered.isEmpty) {
      filtered = catalog;
    }

    // Stable selection using a hash code of name and index
    final seed = (profile.name.hashCode.abs() + dayIndex * 17) % filtered.length;
    final result = <ExerciseCatalogEntry>[];
    for (int i = 0; i < 4; i++) {
      result.add(filtered[(seed + i * 13) % filtered.length]);
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final planService = context.watch<WorkoutPlanService>();

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).colorScheme.surface,
              Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
            ],
          ),
        ),
        child: SafeArea(
          child: StreamBuilder<WorkoutPlan?>(
            stream: planService.watchPlan(uid),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              final plan = snapshot.data;
              if (plan == null) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.fitness_center_outlined,
                        size: 64,
                        color: Theme.of(context).colorScheme.outline,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No workout plan generated yet',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Go Back'),
                      ),
                    ],
                  ),
                );
              }

              return CustomScrollView(
                slivers: [
                  // App Bar / Title
                  SliverAppBar(
                    expandedHeight: 120.0,
                    floating: false,
                    pinned: true,
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    flexibleSpace: FlexibleSpaceBar(
                      title: Text(
                        'QUICK WORKOUT PLAN',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w900,
                              letterSpacing: 2,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                      ),
                      centerTitle: true,
                    ),
                    leading: IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),

                  // Profile Info Card
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                      child: Card(
                        elevation: 0,
                        color: Theme.of(context).colorScheme.surfaceContainerHighest,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: BorderSide(
                            color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                                    child: Icon(
                                      Icons.bolt_rounded,
                                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Quick Workout Details',
                                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                        Text(
                                          'Goal: ${_goalLabel(profile.goal)} • ${_experienceLabel(profile.experienceLevel)}',
                                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                color: Theme.of(context).colorScheme.onSurfaceVariant,
                                              ),
                                        ),
                                        Text(
                                          'Focus Area: ${_focusLabel(profile.targetFocus)}',
                                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                color: Theme.of(context).colorScheme.onSurfaceVariant,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const Divider(height: 24),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  _infoItem(context, 'Days/Week', '${profile.daysPerWeek} Days'),
                                  _infoItem(context, 'Gym Access', profile.hasGymAccess ? 'Yes' : 'No'),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Workout Splits list
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final workoutTitle = plan.workouts[index];
                        final exercises = _getExercisesForSplit(profile, index);

                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                          child: Card(
                            elevation: 4,
                            shadowColor: Colors.black26,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                gradient: LinearGradient(
                                  colors: [
                                    Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                                    Theme.of(context).colorScheme.surface,
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                              ),
                              child: Theme(
                                data: Theme.of(context).copyWith(
                                  dividerColor: Colors.transparent,
                                ),
                                child: ExpansionTile(
                                  leading: CircleAvatar(
                                    backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                                    child: Text(
                                      '${index + 1}',
                                      style: TextStyle(
                                        color: Theme.of(context).colorScheme.onSecondaryContainer,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  title: Text(
                                    'Day ${index + 1}',
                                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                          color: Theme.of(context).colorScheme.secondary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  subtitle: Text(
                                    workoutTitle,
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  childrenPadding: const EdgeInsets.all(16),
                                  initiallyExpanded: index == 0,
                                  children: [
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        'Recommended Exercises:',
                                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                              fontWeight: FontWeight.bold,
                                              letterSpacing: 1.1,
                                              color: Theme.of(context).colorScheme.outline,
                                            ),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    ...exercises.map((exercise) {
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 6.0),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Icon(
                                              Icons.check_circle_outline,
                                              size: 20,
                                              color: Theme.of(context).colorScheme.primary,
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    exercise.name,
                                                    style: const TextStyle(fontWeight: FontWeight.bold),
                                                  ),
                                                  Text(
                                                    'Equipment: ${exercise.equipment} • Focus: ${exercise.primaryMuscles.join(', ')}',
                                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                          color: Theme.of(context).colorScheme.outline,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      childCount: plan.workouts.length,
                    ),
                  ),

                  // Spacer at the end
                  const SliverToBoxAdapter(
                    child: SizedBox(height: 30),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _infoItem(BuildContext context, String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.outline,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
      ],
    );
  }

  String _goalLabel(FitnessGoal g) {
    switch (g) {
      case FitnessGoal.muscleGain:
        return 'Muscle gain';
      case FitnessGoal.fatLoss:
        return 'Fat loss';
      case FitnessGoal.generalFitness:
        return 'General fitness';
      case FitnessGoal.strength:
        return 'Strength';
    }
  }

  String _experienceLabel(ExperienceLevel e) {
    switch (e) {
      case ExperienceLevel.beginner:
        return 'Beginner';
      case ExperienceLevel.intermediate:
        return 'Intermediate';
      case ExperienceLevel.advanced:
        return 'Advanced';
    }
  }

  String _focusLabel(TargetFocus focus) {
    switch (focus) {
      case TargetFocus.fullBody:
        return 'Full Body';
      case TargetFocus.chest:
        return 'Chest';
      case TargetFocus.back:
        return 'Back';
      case TargetFocus.legs:
        return 'Legs';
      case TargetFocus.arms:
        return 'Arms';
      case TargetFocus.shoulders:
        return 'Shoulders';
      case TargetFocus.core:
        return 'Core / Abs';
    }
  }
}
