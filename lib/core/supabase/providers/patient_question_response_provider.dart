import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/patient_question_response_model.dart';
import '../repositories/patient_question_response_repository.dart';
import '../supabase_client.dart';

// Proveedor del repositorio de respuestas de pacientes
final patientQuestionResponseRepositoryProvider = Provider((ref) {
  final supabase = ref.watch(supabaseClientProvider);
  return PatientQuestionResponseRepository(supabase);
});

// Notifier para manejar las respuestas de pacientes en memoria
class PatientQuestionResponseNotifier extends StateNotifier<List<PatientQuestionResponseModel>> {
  final PatientQuestionResponseRepository _repository;

  PatientQuestionResponseNotifier(this._repository) : super([]) {
    _loadPatientQuestionResponses(); // Carga inicial
    _listenToPatientQuestionResponses(); // Escucha cambios en tiempo real
  }

  // Cargar las respuestas de pacientes una vez al iniciar
  Future<void> _loadPatientQuestionResponses() async {
    final patientQuestionResponses = await _repository.getAll();
    state = patientQuestionResponses;
  }

  // Escuchar cambios en la base de datos en tiempo real
  void _listenToPatientQuestionResponses() {
    _repository.streamAll().listen((data) {
      state = data; // 🔥 Mantiene el estado actualizado en tiempo real
    });
  }

  // Métodos para manejar las respuestas de pacientes sin FutureBuilder
  List<PatientQuestionResponseModel> getAllPatientQuestionResponses() => state;

  List<PatientQuestionResponseModel> getPatientQuestionResponsesByAppointmentId(String appointmentId) {
    return state.where((response) => response.appointmentId == appointmentId).toList();
  }

  List<PatientQuestionResponseModel> getPatientQuestionResponsesByQuestionOptionId(String questionOptionId) {
    return state.where((response) => response.questionOptionId == questionOptionId).toList();
  }

  PatientQuestionResponseModel? getPatientQuestionResponseById(String id) {
    try {
      return state.firstWhere((response) => response.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> addPatientQuestionResponse(PatientQuestionResponseModel response) async {
    await _repository.create(response);
  }

  Future<void> deletePatientQuestionResponse(String id) async {
    await _repository.delete(id);
  }

  Future<void> updatePatientQuestionResponse(PatientQuestionResponseModel response) async {
    await _repository.update(response);
  }
}

// Proveedor del StateNotifier
final patientQuestionResponseNotifierProvider =
    StateNotifierProvider<PatientQuestionResponseNotifier, List<PatientQuestionResponseModel>>((ref) {
  final repo = ref.watch(patientQuestionResponseRepositoryProvider);
  return PatientQuestionResponseNotifier(repo);
}); 