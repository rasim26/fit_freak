import 'package:freezed_annotation/freezed_annotation.dart';

part 'excercise_catalog_entry.freezed.dart';
part 'excercise_catalog_entry.g.dart';

/// A single exercise from the bundled free-exercise-db catalog
/// (assets/data/exercises.json). This is read-only reference data —
/// it never gets written back to Firestore.
@freezed
class ExerciseCatalogEntry with _$ExerciseCatalogEntry {
  const factory ExerciseCatalogEntry({
    required String id,
    required String name,
    required String category, // e.g. "strength", "cardio", "stretching"
    required String equipment, // e.g. "barbell", "dumbbell", "none"
    required List<String> primaryMuscles,
    required List<String> secondaryMuscles,
  }) = _ExerciseCatalogEntry;

  factory ExerciseCatalogEntry.fromJson(Map<String, dynamic> json) =>
      _$ExerciseCatalogEntryFromJson(json);
}

/// Result of matching a user-typed exercise name against the catalog.
/// Keeps the raw input alongside the match so nothing the user typed
/// is ever silently discarded.
@freezed
class ExerciseMatch with _$ExerciseMatch {
  const factory ExerciseMatch({
    required String rawInput,
    required ExerciseCatalogEntry entry,
    required double confidence, // 0.0–1.0, similarity score
  }) = _ExerciseMatch;
}
