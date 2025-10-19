import 'exercise_model.dart';

class Workout {
  final String id;
  final String name;
  final String description;
  final List<WorkoutExercise> exercises;
  final DateTime createdAt;
  final String difficulty;
  final int estimatedDuration;
  final String targetMuscleGroup;
  final List<String> tags;

  Workout({
    required this.id,
    required this.name,
    required this.description,
    required this.exercises,
    required this.createdAt,
    required this.difficulty,
    required this.estimatedDuration,
    required this.targetMuscleGroup,
    required this.tags,
  });

  factory Workout.fromJson(Map<String, dynamic> json) {
    return Workout(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      exercises: (json['exercises'] as List)
          .map((e) => WorkoutExercise.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.parse(json['created_at'] as String),
      difficulty: json['difficulty'] as String,
      estimatedDuration: json['estimated_duration'] as int,
      targetMuscleGroup: json['target_muscle_group'] as String,
      tags: (json['tags'] as List).map((e) => e as String).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'exercises': exercises.map((e) => e.toJson()).toList(),
      'created_at': createdAt.toIso8601String(),
      'difficulty': difficulty,
      'estimated_duration': estimatedDuration,
      'target_muscle_group': targetMuscleGroup,
      'tags': tags,
    };
  }
}

class WorkoutExercise {
  final Exercise exercise;
  final List<ExerciseSet> sets;
  final int restBetweenSets;
  final int order;

  WorkoutExercise({
    required this.exercise,
    required this.sets,
    required this.restBetweenSets,
    required this.order,
  });

  factory WorkoutExercise.fromJson(Map<String, dynamic> json) {
    return WorkoutExercise(
      exercise: Exercise.fromJson(json['exercise'] as Map<String, dynamic>),
      sets: (json['sets'] as List)
          .map((e) => ExerciseSet.fromJson(e as Map<String, dynamic>))
          .toList(),
      restBetweenSets: json['rest_between_sets'] as int,
      order: json['order'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'exercise': exercise.toJson(),
      'sets': sets.map((e) => e.toJson()).toList(),
      'rest_between_sets': restBetweenSets,
      'order': order,
    };
  }
}

class ExerciseSet {
  final int reps;
  final double? weight;
  final bool isWarmup;

  ExerciseSet({
    required this.reps,
    this.weight,
    this.isWarmup = false,
  });

  factory ExerciseSet.fromJson(Map<String, dynamic> json) {
    return ExerciseSet(
      reps: json['reps'] as int,
      weight: json['weight'] as double?,
      isWarmup: json['is_warmup'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'reps': reps,
      'weight': weight,
      'is_warmup': isWarmup,
    };
  }
} 