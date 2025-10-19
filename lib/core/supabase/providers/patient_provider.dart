import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/patient_model.dart';
import '../repositories/patient_repository.dart';
import '../services/storage_service.dart';
import '../supabase_client.dart';

// Proveedor del repositorio de pacientes
final patientRepositoryProvider = Provider((ref) {
  final supabase = ref.watch(supabaseClientProvider);
  return PatientRepository(supabase);
});

// Notifier para manejar los pacientes en memoria
class PatientNotifier extends StateNotifier<List<PatientModel>> {
  final PatientRepository _repository;
  final StorageService _storageService;

  PatientNotifier(this._repository, this._storageService) : super([]) {
    print('🏥 PatientNotifier initialized');
    _loadPatients(); // Carga inicial
    _listenToPatients(); // Escucha cambios en tiempo real
  }

  // Cargar los pacientes una vez al iniciar
  Future<void> _loadPatients() async {
    try {
      print('🔄 Loading patients...');
      final patients = await _repository.getAll();
      print('📋 Loaded ${patients.length} patients');
      state = patients;
    } catch (e) {
      print('❌ Error loading patients: $e');
      state = []; // Mantener lista vacía en caso de error
    }
  }

  // Escuchar cambios en la base de datos en tiempo real
  void _listenToPatients() {
    print('👂 Setting up real-time listener for patients');
    _repository.streamAll().listen(
      (data) {
        print('🔄 Real-time update: ${data.length} patients');
        state = data; // 🔥 Mantiene el estado actualizado en tiempo real
      },
      onError: (error) {
        print('❌ Error in real-time listener: $error');
      },
    );
  }

  // Métodos para manejar los pacientes sin FutureBuilder
  List<PatientModel> getAllPatients() {
    print('📊 Getting all patients: ${state.length}');
    return state;
  }

  Future<void> addPatient(PatientModel patient) async {
    try {
      print('➕ Adding patient: ${patient.name}');
      await _repository.create(patient);
      print('✅ Patient added successfully');
    } catch (e) {
      print('❌ Error adding patient: $e');
      rethrow;
    }
  }

  Future<void> deletePatient(String id) async {
    try {
      print('🗑️ Deleting patient: $id');
      await _repository.delete(id);
      print('✅ Patient deleted successfully');
    } catch (e) {
      print('❌ Error deleting patient: $e');
      rethrow;
    }
  }

  Future<void> updatePatient(PatientModel patient) async {
    try {
      print('✏️ Updating patient: ${patient.name}');
      await _repository.update(patient);
      print('✅ Patient updated successfully');
    } catch (e) {
      print('❌ Error updating patient: $e');
      rethrow;
    }
  }

  /// Gets the public URL for a patient's profile image
  /// 
  /// [patient] - The patient model containing the profile image path
  /// Returns the public URL or null if no profile image is set
  String? getProfileImageUrl(PatientModel patient) {
    return _storageService.getProfileImageUrl(patient.profileImage);
  }

  /// Gets the public URL for a profile image by path
  /// 
  /// [imagePath] - The path of the image in the storage bucket
  /// Returns the public URL or null if the path is null or empty
  String? getProfileImageUrlByPath(String? imagePath) {
    return _storageService.getProfileImageUrl(imagePath);
  }
}

// Proveedor del StateNotifier
final patientNotifierProvider =
    StateNotifierProvider<PatientNotifier, List<PatientModel>>((ref) {
  final repo = ref.watch(patientRepositoryProvider);
  final storageService = ref.watch(storageServiceProvider);
  return PatientNotifier(repo, storageService);
}); 