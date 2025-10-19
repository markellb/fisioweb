import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/therapist_model.dart';
import '../repositories/therapist_repository.dart';
import '../services/storage_service.dart';
import '../supabase_client.dart';

// Proveedor del repositorio de terapeutas
final therapistRepositoryProvider = Provider((ref) {
  final supabase = ref.watch(supabaseClientProvider);
  return TherapistRepository(supabase);
});

// Notifier para manejar los terapeutas en memoria
class TherapistNotifier extends StateNotifier<List<TherapistModel>> {
  final TherapistRepository _repository;
  final StorageService _storageService;

  TherapistNotifier(this._repository, this._storageService) : super([]) {
    _initialize();
  }

  // Inicializar el notifier
  void _initialize() {
    _loadTherapists(); // Carga inicial
    _listenToTherapists(); // Escucha cambios en tiempo real
  }

  // Cargar los terapeutas una vez al iniciar
  Future<void> _loadTherapists() async {
    try {
      final therapists = await _repository.getAll();
      state = therapists;
      print("✅ TherapistNotifier: Cargados ${therapists.length} therapists");
    } catch (e) {
      print("❌ Error cargando therapists: $e");
      state = [];
    }
  }

  // Escuchar cambios en la base de datos en tiempo real
  void _listenToTherapists() {
    _repository.streamAll().listen((data) {
      state = data; // 🔥 Mantiene el estado actualizado en tiempo real
    });
  }

  // Métodos para manejar los terapeutas sin FutureBuilder
  List<TherapistModel> getAllTherapists() => state;

  TherapistModel? getTherapistById(String id) {
    try {
      return state.firstWhere((therapist) => therapist.id == id);
    } catch (e) {
      return null;
    }
  }


  Future<void> addTherapist(TherapistModel therapist) async {
    await _repository.create(therapist);
  }

  Future<void> deleteTherapist(String id) async {
    await _repository.delete(id);
  }

  Future<void> updateTherapist(TherapistModel therapist) async {
    await _repository.update(therapist);
  }

  /// Gets the public URL for a therapist's profile image
  /// 
  /// [therapist] - The therapist model containing the profile image path
  /// Returns the public URL or null if no profile image is set
  String? getProfileImageUrl(TherapistModel therapist) {
    return _storageService.getProfileImageUrl(therapist.profileImage);
  }

  /// Gets the public URL for a therapist profile image by path
  /// 
  /// [imagePath] - The path of the image in the storage bucket
  /// Returns the public URL or null if the path is null or empty
  String? getProfileImageUrlByPath(String? imagePath) {
    return _storageService.getProfileImageUrl(imagePath);
  }
}

// Proveedor del StateNotifier
final therapistNotifierProvider =
    StateNotifierProvider<TherapistNotifier, List<TherapistModel>>((ref) {
  final repo = ref.watch(therapistRepositoryProvider);
  final storageService = ref.watch(storageServiceProvider);
  return TherapistNotifier(repo, storageService);
}); 