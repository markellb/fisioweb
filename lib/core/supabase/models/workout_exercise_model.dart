class WorkoutExerciseModel {
  final int id;
  final int exerciseId;
  final int workoutId;
  final int workoutOrder;
  final int? series;
  final int? reps;
  final double? weight;
  final int? time;
  final String? comments;
  final DateTime createdAt;

  const WorkoutExerciseModel({
    required this.id,
    required this.exerciseId,
    required this.workoutId,
    required this.workoutOrder,
    this.series,
    this.reps,
    this.weight,
    this.time,
    this.comments,
    required this.createdAt,
  });

  factory WorkoutExerciseModel.fromJson(Map<String, dynamic> json) {
    return WorkoutExerciseModel(
      id: json['id'] as int,
      exerciseId: json['exercise_id'] as int,
      workoutId: json['workout_id'] as int,
      workoutOrder: json['workout_order'] as int,
      series: json['series'] as int?,
      reps: json['reps'] as int?,
      weight: json['weight'] != null ? (json['weight'] as num).toDouble() : null,
      time: json['time'] as int?,
      comments: json['comments'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'exercise_id': exerciseId,
      'workout_id': workoutId,
      'workout_order': workoutOrder,
      'series': series,
      'reps': reps,
      'weight': weight,
      'time': time,
      'comments': comments,
      'created_at': createdAt.toIso8601String(),
    };
  }

  WorkoutExerciseModel copyWith({
    int? id,
    int? exerciseId,
    int? workoutId,
    int? workoutOrder,
    int? series,
    int? reps,
    double? weight,
    int? time,
    String? comments,
    DateTime? createdAt,
  }) {
    return WorkoutExerciseModel(
      id: id ?? this.id,
      exerciseId: exerciseId ?? this.exerciseId,
      workoutId: workoutId ?? this.workoutId,
      workoutOrder: workoutOrder ?? this.workoutOrder,
      series: series ?? this.series,
      reps: reps ?? this.reps,
      weight: weight ?? this.weight,
      time: time ?? this.time,
      comments: comments ?? this.comments,
      createdAt: createdAt ?? this.createdAt,
    );
  }
} 