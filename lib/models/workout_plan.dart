class WorkoutPlan {
  WorkoutPlan({required this.workouts, DateTime? createdAt})
    : createdAt = createdAt ?? DateTime.now();

  final List<String> workouts;
  final DateTime createdAt;

  factory WorkoutPlan.fromJson(Map<String, dynamic> json) {
    return WorkoutPlan(
      workouts: List<String>.from(
        json['workouts'] as List<dynamic>? ?? const [],
      ),
      createdAt:
          DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'workouts': workouts, 'createdAt': createdAt.toIso8601String()};
  }
}
