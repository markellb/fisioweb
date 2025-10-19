import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/exercise_model.dart';
import '../repositories/exercise_repository.dart';
import '../supabase_client.dart';

// Proveedor del repositorio de ejercicios
final exerciseRepositoryProvider = Provider((ref) {
  final supabase = ref.watch(supabaseClientProvider);
  return ExerciseRepository(supabase);
});

// Notifier para manejar los ejercicios en memoria
class ExerciseNotifier extends StateNotifier<List<ExerciseModel>> {
  final ExerciseRepository _repository;

  ExerciseNotifier(this._repository) : super([]) {
    _loadExercises(); // Carga inicial
    _listenToExercises(); // Escucha cambios en tiempo real
  }

  // Cargar los ejercicios una vez al iniciar
  Future<void> _loadExercises() async {
    final exercises = await _repository.getAll();
    state = exercises;
  }

  // Escuchar cambios en la base de datos en tiempo real
  void _listenToExercises() {
    _repository.streamAll().listen((data) {
      state = data; // 🔥 Mantiene el estado actualizado en tiempo real
    });
  }

  // Métodos para manejar los ejercicios sin FutureBuilder
  List<ExerciseModel> getAllExercises() => state;

  List<ExerciseModel> getExercisesByCategory(String category) {
    return state.where((exercise) => 
        exercise.categories?.contains(category) ?? false).toList();
  }

  List<ExerciseModel> getExercisesByEquipment(String equipment) {
    return state.where((exercise) => 
        exercise.equipment?.contains(equipment) ?? false).toList();
  }

  List<ExerciseModel> getExercisesByMuscle(String muscle) {
    return state.where((exercise) => 
        (exercise.primaryMuscle?.contains(muscle) ?? false) ||
        (exercise.secondaryMuscle?.contains(muscle) ?? false)).toList();
  }

  ExerciseModel? getExerciseByWgerId(String wgerId) {
    try {
      return state.firstWhere((exercise) => exercise.wgerId == wgerId);
    } catch (e) {
      return null;
    }
  }

  Future<void> addExercise(ExerciseModel exercise) async {
    await _repository.create(exercise);
  }

  Future<void> deleteExercise(int id) async {
    await _repository.delete(id);
  }

  Future<void> updateExercise(ExerciseModel exercise) async {
    await _repository.update(exercise);
  }
}

// Proveedor del StateNotifier
final exerciseNotifierProvider =
    StateNotifierProvider<ExerciseNotifier, List<ExerciseModel>>((ref) {
  final repo = ref.watch(exerciseRepositoryProvider);
  return ExerciseNotifier(repo);
}); 