import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/assigned_workout_model.dart';
import '../repositories/assigned_workout_repository.dart';
import '../supabase_client.dart';

// Proveedor del repositorio de rutinas asignadas
final assignedWorkoutRepositoryProvider = Provider((ref) {
  final supabase = ref.watch(supabaseClientProvider);
  return AssignedWorkoutRepository(supabase);
});

// Notifier para manejar las rutinas asignadas en memoria
class AssignedWorkoutNotifier extends StateNotifier<List<AssignedWorkoutModel>> {
  final AssignedWorkoutRepository _repository;

  AssignedWorkoutNotifier(this._repository) : super([]) {
    _loadAssignedWorkouts(); // Carga inicial
    _listenToAssignedWorkouts(); // Escucha cambios en tiempo real
  }

  // Cargar las rutinas asignadas una vez al iniciar
  Future<void> _loadAssignedWorkouts() async {
    final assignedWorkouts = await _repository.getAll();
    state = assignedWorkouts;
  }

  // Escuchar cambios en la base de datos en tiempo real
  void _listenToAssignedWorkouts() {
    _repository.streamAll().listen((data) {
      state = data; // 🔥 Mantiene el estado actualizado en tiempo real
    });
  }

  // Métodos para manejar las rutinas asignadas sin FutureBuilder
  List<AssignedWorkoutModel> getAllAssignedWorkouts() => state;

  List<AssignedWorkoutModel> getAssignedWorkoutsByTherapistId(String therapistId) {
    return state.where((assignedWorkout) => assignedWorkout.therapistId == therapistId).toList();
  }

  List<AssignedWorkoutModel> getAssignedWorkoutsByPatientId(String patientId) {
    return state.where((assignedWorkout) => assignedWorkout.patientId == patientId).toList();
  }

  List<AssignedWorkoutModel> getAssignedWorkoutsByWorkoutId(int workoutId) {
    return state.where((assignedWorkout) => assignedWorkout.workoutId == workoutId).toList();
  }

  List<AssignedWorkoutModel> getAssignedWorkoutsByTherapistAndPatient(String therapistId, String patientId) {
    return state.where((assignedWorkout) => 
        assignedWorkout.therapistId == therapistId && 
        assignedWorkout.patientId == patientId).toList();
  }

  Future<void> addAssignedWorkout(AssignedWorkoutModel assignedWorkout) async {
    await _repository.create(assignedWorkout);
  }

  Future<void> deleteAssignedWorkout(int id) async {
    await _repository.delete(id);
  }

  Future<void> updateAssignedWorkout(AssignedWorkoutModel assignedWorkout) async {
    await _repository.update(assignedWorkout);
  }
}

// Proveedor del StateNotifier
final assignedWorkoutNotifierProvider =
    StateNotifierProvider<AssignedWorkoutNotifier, List<AssignedWorkoutModel>>((ref) {
  final repo = ref.watch(assignedWorkoutRepositoryProvider);
  return AssignedWorkoutNotifier(repo);
}); 