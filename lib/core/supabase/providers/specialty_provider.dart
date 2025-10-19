import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/specialty_model.dart';
import '../repositories/specialty_repository.dart';
import '../supabase_client.dart';

// Proveedor del repositorio de especialidades
final specialtyRepositoryProvider = Provider((ref) {
  final supabase = ref.watch(supabaseClientProvider);
  return SpecialtyRepository(supabase);
});

// Notifier para manejar las especialidades en memoria
class SpecialtyNotifier extends StateNotifier<List<SpecialtyModel>> {
  final SpecialtyRepository _repository;

  SpecialtyNotifier(this._repository) : super([]) {
    _initialize();
  }

  // Inicializar el notifier
  void _initialize() {
    _loadSpecialties(); // Carga inicial
    _listenToSpecialties(); // Escucha cambios en tiempo real
  }

  // Cargar las especialidades una vez al iniciar
  Future<void> _loadSpecialties() async {
    try {
      final specialties = await _repository.getAll();
      state = specialties;
      print("✅ SpecialtyNotifier: Cargadas ${specialties.length} specialties");
    } catch (e) {
      print("❌ Error cargando specialties: $e");
      state = [];
    }
  }

  // Escuchar cambios en la base de datos en tiempo real
  void _listenToSpecialties() {
    _repository.streamAll().listen((data) {
      state = data; // 🔥 Mantiene el estado actualizado en tiempo real
    });
  }

  // Métodos para manejar las especialidades sin FutureBuilder
  List<SpecialtyModel> getAllSpecialties() => state;

  /// Obtiene una lista de especialidades basada en los IDs proporcionados
  /// 
  /// [ids] - Lista de IDs de especialidades a buscar
  /// Returns una lista de SpecialtyModel que coinciden con los IDs proporcionados
  List<SpecialtyModel> getSpecialtiesByIds(List<String> ids) {
    return state.where((specialty) => ids.contains(specialty.id)).toList();
  }

  Future<void> addSpecialty(SpecialtyModel specialty) async {
    await _repository.create(specialty);
  }

  Future<void> deleteSpecialty(String id) async {
    await _repository.delete(id);
  }

  Future<void> updateSpecialty(SpecialtyModel specialty) async {
    await _repository.update(specialty);
  }
}

// Proveedor del StateNotifier
final specialtyNotifierProvider =
    StateNotifierProvider<SpecialtyNotifier, List<SpecialtyModel>>((ref) {
  final repo = ref.watch(specialtyRepositoryProvider);
  return SpecialtyNotifier(repo);
}); 