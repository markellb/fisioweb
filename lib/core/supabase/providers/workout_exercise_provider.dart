import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/workout_exercise_model.dart';
import '../repositories/workout_exercise_repository.dart';
import '../supabase_client.dart';

// Proveedor del repositorio de ejercicios de rutinas
final workoutExerciseRepositoryProvider = Provider((ref) {
  final supabase = ref.watch(supabaseClientProvider);
  return WorkoutExerciseRepository(supabase);
});

// Notifier para manejar los ejercicios de rutinas en memoria
class WorkoutExerciseNotifier extends StateNotifier<List<WorkoutExerciseModel>> {
  final WorkoutExerciseRepository _repository;

  WorkoutExerciseNotifier(this._repository) : super([]) {
    _loadWorkoutExercises(); // Carga inicial
    _listenToWorkoutExercises(); // Escucha cambios en tiempo real
  }

  // Cargar los ejercicios de rutinas una vez al iniciar
  Future<void> _loadWorkoutExercises() async {
    final workoutExercises = await _repository.getAll();
    state = workoutExercises;
  }

  // Escuchar cambios en la base de datos en tiempo real
  void _listenToWorkoutExercises() {
    _repository.streamAll().listen((data) {
      state = data; // 🔥 Mantiene el estado actualizado en tiempo real
    });
  }

  // Métodos para manejar los ejercicios de rutinas sin FutureBuilder
  List<WorkoutExerciseModel> getAllWorkoutExercises() => state;

  List<WorkoutExerciseModel> getWorkoutExercisesByWorkoutId(int workoutId) {
    return state.where((workoutExercise) => workoutExercise.workoutId == workoutId)
        .toList()
      ..sort((a, b) => a.workoutOrder.compareTo(b.workoutOrder));
  }

  List<WorkoutExerciseModel> getWorkoutExercisesByExerciseId(int exerciseId) {
    return state.where((workoutExercise) => workoutExercise.exerciseId == exerciseId).toList();
  }

  Future<void> addWorkoutExercise(WorkoutExerciseModel workoutExercise) async {
    await _repository.create(workoutExercise);
  }

  Future<void> deleteWorkoutExercise(int id) async {
    await _repository.delete(id);
  }

  Future<void> updateWorkoutExercise(WorkoutExerciseModel workoutExercise) async {
    await _repository.update(workoutExercise);
  }
}

// Proveedor del StateNotifier
final workoutExerciseNotifierProvider =
    StateNotifierProvider<WorkoutExerciseNotifier, List<WorkoutExerciseModel>>((ref) {
  final repo = ref.watch(workoutExerciseRepositoryProvider);
  return WorkoutExerciseNotifier(repo);
}); 