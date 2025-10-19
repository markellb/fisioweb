import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/workout_model.dart';
import '../../data/models/exercise_model.dart';
import 'wger_provider.dart';

final workoutProvider = FutureProvider<List<Workout>>((ref) async {
  // Get real exercises from wger repository
  final repository = ref.watch(wgerRepositoryProvider);
  final exercises = await repository.getExercises();
  
  // Create workouts with real exercises
  return [
    Workout(
      id: '1',
      name: 'Entrenamiento Full Body',
      description: 'Rutina completa para trabajar todo el cuerpo en una sola sesión. Ideal para principiantes.',
      exercises: [
        WorkoutExercise(
          exercise: exercises.firstWhere(
            (e) => e.name.toLowerCase().contains('sentadilla'),
            orElse: () => exercises.first,
          ),
          sets: [
            ExerciseSet(reps: 12, weight: 20, isWarmup: true),
            ExerciseSet(reps: 10, weight: 30),
            ExerciseSet(reps: 8, weight: 40),
          ],
          restBetweenSets: 90,
          order: 1,
        ),
        WorkoutExercise(
          exercise: exercises.firstWhere(
            (e) => e.name.toLowerCase().contains('press de banca'),
            orElse: () => exercises.first,
          ),
          sets: [
            ExerciseSet(reps: 12, weight: 20, isWarmup: true),
            ExerciseSet(reps: 10, weight: 30),
            ExerciseSet(reps: 8, weight: 40),
          ],
          restBetweenSets: 90,
          order: 2,
        ),
      ],
      createdAt: DateTime.now(),
      difficulty: 'Principiante',
      estimatedDuration: 45,
      targetMuscleGroup: 'Full Body',
      tags: ['principiante', 'full body', 'fuerza'],
    ),
    Workout(
      id: '2',
      name: 'Entrenamiento de Espalda',
      description: 'Rutina enfocada en el desarrollo de la espalda y bíceps.',
      exercises: [
        WorkoutExercise(
          exercise: exercises.firstWhere(
            (e) => e.name.toLowerCase().contains('dominada'),
            orElse: () => exercises.first,
          ),
          sets: [
            ExerciseSet(reps: 8),
            ExerciseSet(reps: 8),
            ExerciseSet(reps: 8),
          ],
          restBetweenSets: 120,
          order: 1,
        ),
        WorkoutExercise(
          exercise: exercises.firstWhere(
            (e) => e.name.toLowerCase().contains('remo'),
            orElse: () => exercises.first,
          ),
          sets: [
            ExerciseSet(reps: 12, weight: 30),
            ExerciseSet(reps: 10, weight: 40),
            ExerciseSet(reps: 8, weight: 50),
          ],
          restBetweenSets: 90,
          order: 2,
        ),
      ],
      createdAt: DateTime.now(),
      difficulty: 'Intermedio',
      estimatedDuration: 60,
      targetMuscleGroup: 'Espalda',
      tags: ['intermedio', 'espalda', 'fuerza'],
    ),
    Workout(
      id: '3',
      name: 'Entrenamiento de Piernas',
      description: 'Rutina intensa para el desarrollo de las piernas.',
      exercises: [
        WorkoutExercise(
          exercise: exercises.firstWhere(
            (e) => e.name.toLowerCase().contains('sentadilla frontal'),
            orElse: () => exercises.first,
          ),
          sets: [
            ExerciseSet(reps: 12, weight: 20, isWarmup: true),
            ExerciseSet(reps: 10, weight: 30),
            ExerciseSet(reps: 8, weight: 40),
          ],
          restBetweenSets: 120,
          order: 1,
        ),
        WorkoutExercise(
          exercise: exercises.firstWhere(
            (e) => e.name.toLowerCase().contains('peso muerto'),
            orElse: () => exercises.first,
          ),
          sets: [
            ExerciseSet(reps: 12, weight: 40, isWarmup: true),
            ExerciseSet(reps: 10, weight: 60),
            ExerciseSet(reps: 8, weight: 80),
          ],
          restBetweenSets: 120,
          order: 2,
        ),
      ],
      createdAt: DateTime.now(),
      difficulty: 'Avanzado',
      estimatedDuration: 75,
      targetMuscleGroup: 'Piernas',
      tags: ['avanzado', 'piernas', 'fuerza'],
    ),
  ];
}); 