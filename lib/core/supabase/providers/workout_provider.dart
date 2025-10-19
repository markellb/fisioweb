import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/workout_model.dart';
import '../repositories/workout_repository.dart';
import '../supabase_client.dart';

// Proveedor del repositorio de rutinas
final workoutRepositoryProvider = Provider((ref) {
  final supabase = ref.watch(supabaseClientProvider);
  return WorkoutRepository(supabase);
});

// Notifier para manejar las rutinas en memoria
class WorkoutNotifier extends StateNotifier<List<WorkoutModel>> {
  final WorkoutRepository _repository;

  WorkoutNotifier(this._repository) : super([]) {
    _loadWorkouts(); // Carga inicial
    _listenToWorkouts(); // Escucha cambios en tiempo real
  }

  // Cargar las rutinas una vez al iniciar
  Future<void> _loadWorkouts() async {
    final workouts = await _repository.getAll();
    state = workouts;
  }

  // Escuchar cambios en la base de datos en tiempo real
  void _listenToWorkouts() {
    _repository.streamAll().listen((data) {
      state = data; // 🔥 Mantiene el estado actualizado en tiempo real
    });
  }

  // Métodos para manejar las rutinas sin FutureBuilder
  List<WorkoutModel> getAllWorkouts() => state;

  List<WorkoutModel> getWorkoutsByName(String name) {
    return state.where((workout) => 
        workout.name.toLowerCase().contains(name.toLowerCase())).toList();
  }

  Future<void> addWorkout(WorkoutModel workout) async {
    await _repository.create(workout);
  }

  Future<void> deleteWorkout(int id) async {
    await _repository.delete(id);
  }

  Future<void> updateWorkout(WorkoutModel workout) async {
    await _repository.update(workout);
  }
}

// Proveedor del StateNotifier
final workoutNotifierProvider =
    StateNotifierProvider<WorkoutNotifier, List<WorkoutModel>>((ref) {
  final repo = ref.watch(workoutRepositoryProvider);
  return WorkoutNotifier(repo);
}); 