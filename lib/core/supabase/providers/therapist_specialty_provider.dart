import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/therapist_specialty_model.dart';
import '../repositories/therapist_specialty_repository.dart';
import '../supabase_client.dart';

// Proveedor del repositorio de especialidades de terapeutas
final therapistSpecialtyRepositoryProvider = Provider((ref) {
  final supabase = ref.watch(supabaseClientProvider);
  return TherapistSpecialtyRepository(supabase);
});

// Notifier para manejar las especialidades de terapeutas en memoria
class TherapistSpecialtyNotifier extends StateNotifier<List<TherapistSpecialtyModel>> {
  final TherapistSpecialtyRepository _repository;

  TherapistSpecialtyNotifier(this._repository) : super([]) {
    _initialize();
  }

  // Inicializar el notifier
  void _initialize() {
    _loadTherapistSpecialties(); // Carga inicial
    _listenToTherapistSpecialties(); // Escucha cambios en tiempo real
  }

  // Cargar las especialidades de terapeutas una vez al iniciar
  Future<void> _loadTherapistSpecialties() async {
    try {
      final therapistSpecialties = await _repository.getAll();
      state = therapistSpecialties;
      print("✅ TherapistSpecialtyNotifier: Cargados ${therapistSpecialties.length} therapist specialties");
    } catch (e) {
      print("❌ Error cargando therapist specialties: $e");
      state = [];
    }
  }

  // Escuchar cambios en la base de datos en tiempo real
  void _listenToTherapistSpecialties() {
    _repository.streamAll().listen((data) {
      state = data; // 🔥 Mantiene el estado actualizado en tiempo real
    });
  }

  // Métodos para manejar las especialidades de terapeutas sin FutureBuilder
  List<TherapistSpecialtyModel> getAllTherapistSpecialties() => state;

  List<TherapistSpecialtyModel> getTherapistSpecialtiesByTherapistId(String therapistId) {
    return state.where((therapistSpecialty) => therapistSpecialty.therapistId == therapistId).toList();
  }

  List<TherapistSpecialtyModel> getTherapistSpecialtiesBySpecialtyId(String specialtyId) {
    return state.where((therapistSpecialty) => therapistSpecialty.specialtyId == specialtyId).toList();
  }

  TherapistSpecialtyModel? getTherapistSpecialtyByTherapistAndSpecialty(String therapistId, String specialtyId) {
    try {
      return state.firstWhere((therapistSpecialty) => 
          therapistSpecialty.therapistId == therapistId && 
          therapistSpecialty.specialtyId == specialtyId);
    } catch (e) {
      return null;
    }
  }

  Future<void> addTherapistSpecialty(TherapistSpecialtyModel therapistSpecialty) async {
    await _repository.create(therapistSpecialty);
  }

  Future<void> deleteTherapistSpecialty(String therapistId, String specialtyId) async {
    await _repository.delete(therapistId, specialtyId);
  }

  Future<void> updateTherapistSpecialty(TherapistSpecialtyModel therapistSpecialty) async {
    await _repository.update(therapistSpecialty);
  }
}

// Proveedor del StateNotifier
final therapistSpecialtyNotifierProvider =
    StateNotifierProvider<TherapistSpecialtyNotifier, List<TherapistSpecialtyModel>>((ref) {
  final repo = ref.watch(therapistSpecialtyRepositoryProvider);
  return TherapistSpecialtyNotifier(repo);
}); 