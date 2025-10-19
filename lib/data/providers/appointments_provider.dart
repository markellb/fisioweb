import 'package:fisioapp/data/startup_data.dart';
import 'package:fisioapp/models/appointment.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

//  Los Providers se usan para manejar estados y variables que son dinámicas, que van cambiando en la app y están interconectados entre las distintas pantallas
//  Usaremos riverpod, que es un tipo de Provider, pero una versión más moderna y conveniente
//  Los providers tienen 'consumers'

//  Tipicamente se termina llamando con 'Notifier' a la clase del StateNotifierProvider que hemos creado
//  Tenemos que decir el tipo de variable que vamos a manejar en el provider indicado entre <>
class AppointmentsNotifier extends StateNotifier<List<Appointment>> {
  //  Hay que definir el estado inicial de el provider y los métodos que lo harán cambiar
  //  Constructor: Le pasamos en super(..) la data que queremos inicializar. En este caso inicializamos un empty list
  AppointmentsNotifier() : super(mockAppointments);

  void addAppointment(Appointment appointment) {
    state = [...state, appointment];
    // Ordenar por fecha después de añadir
    state.sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  void updateAppointment(Appointment updatedAppointment) {
    state = state.map((appointment) {
      return appointment.therapist.id == updatedAppointment.therapist.id &&
              appointment.dateTime == updatedAppointment.dateTime
          ? updatedAppointment
          : appointment;
    }).toList();
    // Ordenar por fecha después de actualizar
    state.sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  void removeAppointment(Appointment appointment) {
    state = state.where((a) =>
        a.therapist.id != appointment.therapist.id ||
        a.dateTime != appointment.dateTime).toList();
  }

  List<Appointment> getAppointmentsByPatient(String patientId) {
    return state.where((appointment) => appointment.pacient.id == patientId).toList();
  }

  List<Appointment> getAppointmentsByTherapist(String therapistId) {
    return state.where((appointment) => appointment.therapist.id == therapistId).toList();
  }

  List<Appointment> getUpcomingAppointments() {
    final now = DateTime.now();
    return state.where((appointment) => appointment.dateTime.isAfter(now)).toList();
  }

  List<Appointment> getPastAppointments() {
    final now = DateTime.now();
    return state.where((appointment) => appointment.dateTime.isBefore(now)).toList();
  }

  List<Appointment> getAppointmentsByStatus(AppointmentStatus status) {
    return state.where((appointment) => appointment.status == status).toList();
  }
}

//  StateNotifierProvider es mejor que Provider para usar datos que va cambiando
//  Siempre vamos a crear una función que nos devuelve ref de tipo ProviderRef<Object?>
//  Hay que definir el tipo de variable que devuelve con return y el tipo de variables que maneja el propio Provider entre <>
final appointmentsProvider =
    StateNotifierProvider<AppointmentsNotifier, List<Appointment>>((ref) {
  return AppointmentsNotifier();
});