import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fit_freak/models/user_profile.dart';
import 'package:fit_freak/profile_setup_viewmodel.dart';
import 'package:fit_freak/workout_plan_screen.dart';

class ProfileSetupScreen extends StatelessWidget {
  const ProfileSetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProfileSetupViewModel>();

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).colorScheme.surface,
              Theme.of(
                context,
              ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
            ],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            children: [
              const SizedBox(height: 12),
              // Header
              Icon(
                Icons.bolt_rounded,
                size: 48,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 12),
              Text(
                'QUICK WORKOUT',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  letterSpacing: 3,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Generate a quick workout plan instantly',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
              const SizedBox(height: 24),

              // Card Section 2: Fitness Goal
              _sectionCard(
                context,
                title: 'Fitness Goal',
                icon: Icons.track_changes,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: FitnessGoal.values.map((g) {
                      final isSelected = vm.goal == g;
                      return ChoiceChip(
                        label: Text(_goalLabel(g)),
                        selected: isSelected,
                        onSelected: (_) =>
                            context.read<ProfileSetupViewModel>().updateGoal(g),
                        selectedColor: Theme.of(
                          context,
                        ).colorScheme.primaryContainer.withValues(alpha: 0.8),
                        labelStyle: TextStyle(
                          color: isSelected
                              ? Theme.of(context).colorScheme.onPrimaryContainer
                              : Theme.of(context).colorScheme.onSurface,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Card Section 2.5: Target Focus
              _sectionCard(
                context,
                title: 'Target Focus Area',
                icon: Icons.ads_click,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: TargetFocus.values.map((tf) {
                      final isSelected = vm.targetFocus == tf;
                      return ChoiceChip(
                        label: Text(_focusLabel(tf)),
                        selected: isSelected,
                        onSelected: (_) => context
                            .read<ProfileSetupViewModel>()
                            .updateTargetFocus(tf),
                        selectedColor: Theme.of(
                          context,
                        ).colorScheme.primaryContainer.withValues(alpha: 0.8),
                        labelStyle: TextStyle(
                          color: isSelected
                              ? Theme.of(context).colorScheme.onPrimaryContainer
                              : Theme.of(context).colorScheme.onSurface,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Card Section 3: Training Info
              _sectionCard(
                context,
                title: 'Preferences & Schedule',
                icon: Icons.tune,
                children: [
                  Text(
                    'Experience Level',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: ExperienceLevel.values.map((e) {
                      final isSelected = vm.experienceLevel == e;
                      return ChoiceChip(
                        label: Text(_experienceLabel(e)),
                        selected: isSelected,
                        onSelected: (_) => context
                            .read<ProfileSetupViewModel>()
                            .updateExperience(e),
                        selectedColor: Theme.of(
                          context,
                        ).colorScheme.primaryContainer.withValues(alpha: 0.8),
                        labelStyle: TextStyle(
                          color: isSelected
                              ? Theme.of(context).colorScheme.onPrimaryContainer
                              : Theme.of(context).colorScheme.onSurface,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Days per week',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${vm.daysPerWeek} days',
                          style: TextStyle(
                            color: Theme.of(
                              context,
                            ).colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: vm.daysPerWeek.toDouble(),
                    min: 2,
                    max: 6,
                    divisions: 4,
                    onChanged: (v) => context
                        .read<ProfileSetupViewModel>()
                        .updateDaysPerWeek(v.round()),
                  ),
                  const Divider(height: 24),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                      'Gym Access',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: const Text(
                      'Off = bodyweight / home equipment only',
                    ),
                    value: vm.hasGymAccess,
                    onChanged: context
                        .read<ProfileSetupViewModel>()
                        .updateGymAccess,
                  ),
                ],
              ),

              if (vm.error != null) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.errorContainer.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: Theme.of(context).colorScheme.error,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          vm.error!,
                          style: TextStyle(
                            color: Theme.of(
                              context,
                            ).colorScheme.onErrorContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 32),
              SizedBox(
                height: 54,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: vm.isSubmitting
                      ? null
                      : () async {
                          final success = await context
                              .read<ProfileSetupViewModel>()
                              .submit();
                          if (success && context.mounted) {
                            final profile = UserProfile(
                              name: vm.name,
                              age: vm.age ?? 0,
                              heightCm: vm.heightCm ?? 0.0,
                              weightKg: vm.weightKg ?? 0.0,
                              goal: vm.goal,
                              experienceLevel: vm.experienceLevel,
                              daysPerWeek: vm.daysPerWeek,
                              hasGymAccess: vm.hasGymAccess,
                              targetFocus: vm.targetFocus,
                            );
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => WorkoutPlanScreen(
                                  profile: profile,
                                  uid: 'guest_user_123',
                                ),
                              ),
                            );
                          }
                        },
                  child: vm.isSubmitting
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          'Generate Quick Plan',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 0,
      color: Theme.of(
        context,
      ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: Theme.of(
            context,
          ).colorScheme.outlineVariant.withValues(alpha: 0.3),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  size: 20,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            ...children,
          ],
        ),
      ),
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
