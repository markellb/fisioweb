import 'package:fisioapp/models/pacient.dart';
import 'package:fisioapp/models/therapist.dart';

enum AppointmentStatus {
  libre,
  pendiente,
  confirmada,
  realizada,
  cancelada,
}

class Appointment {
  final Therapist therapist;
  final Pacient pacient;
  final String specialty;
  final DateTime dateTime;
  final AppointmentStatus status;

  Appointment({
    required this.therapist,
    required this.pacient,
    required this.specialty,
    required this.dateTime,
    required this.status,
  });
}