import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/appointment_model.dart';
import '../repositories/appointment_repository.dart';
import '../supabase_client.dart';

final appointmentRepositoryProvider = Provider((ref) {
  final supabase = ref.watch(supabaseClientProvider);
  return AppointmentRepository(supabase);
});

class AppointmentNotifier extends StateNotifier<List<AppointmentModel>> {
  final AppointmentRepository _repository;

  AppointmentNotifier(this._repository) : super([]) {
    _loadAppointments();
    _listenToAppointments();
  }

  Future<void> _loadAppointments() async {
    final appointments = await _repository.getAll();
    state = appointments;
  }

  void _listenToAppointments() {
    _repository.streamAll().listen((data) {
      state = data;
    });
  }

  List<AppointmentModel> getAllAppointments() => state;

  List<AppointmentModel> getAppointmentsByPacient(String pacientId) {
    return state.where((appointment) => appointment.pacientId == pacientId).toList();
  }

  List<AppointmentModel> getAppointmentsByTherapist(String therapistId) {
    return state.where((appointment) => appointment.therapistId == therapistId).toList();
  }

  List<AppointmentModel> getAppointmentsByStatus(String status) {
    return state.where((appointment) => appointment.status == status).toList();
  }

  Future<void> addAppointment(AppointmentModel appointment) async {
    await _repository.create(appointment);
  }

  Future<void> deleteAppointment(String id) async {
    await _repository.delete(id);
  }

  Future<void> updateAppointment(AppointmentModel appointment) async {
    await _repository.update(appointment);
  }
}

final appointmentNotifierProvider =
    StateNotifierProvider<AppointmentNotifier, List<AppointmentModel>>((ref) {
  final repo = ref.watch(appointmentRepositoryProvider);
  return AppointmentNotifier(repo);
}); 