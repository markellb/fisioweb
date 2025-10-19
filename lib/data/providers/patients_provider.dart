import 'package:fisioapp/data/startup_data.dart';
import 'package:fisioapp/models/pacient.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


//  Los Providers se usan para manejar estados y variables que son dinámicas, que van cambiando en la app y están interconectados entre las distintas pantallas
//  Usaremos riverpod, que es un tipo de Provider, pero una versión más moderna y conveniente
//  Los providers tienen 'consumers'

//  Tipicamente se termina llamando con 'Notifier' a la clase del StateNotifierProvider que hemos creado
//  Tenemos que decir el tipo de variable que vamos a manejar en el provider indicado entre <>
class PatientsNotifier extends StateNotifier<List<Pacient>> {
  //  Hay que definir el estado inicial de el provider y los métodos que lo harán cambiar
  //  Constructor: Le pasamos en super(..) la data que queremos inicializar. En este caso inicializamos un empty list
  PatientsNotifier() : super(mockPatients);

  void addPatient(Pacient patient) {
    state = [...state, patient];
  }

  void updatePatient(Pacient updatedPatient) {
    state = state.map((patient) {
      return patient.id == updatedPatient.id ? updatedPatient : patient;
    }).toList();
  }

  void removePatient(String patientId) {
    state = state.where((patient) => patient.id != patientId).toList();
  }

  Pacient? getPatientById(String id) {
    try {
      return state.firstWhere((patient) => patient.id == id);
    } catch (e) {
      return null;
    }
  }
} 

//  StateNotifierProvider es mejor que Provider para usar datos que va cambiando
//  Siempre vamos a crear una función que nos devuelve ref de tipo ProviderRef<Object?>
//  Hay que definir el tipo de variable que devuelve con return y el tipo de variables que maneja el propio Provider entre <>
final patientsProvider =
    StateNotifierProvider<PatientsNotifier, List<Pacient>>((ref) {
  return PatientsNotifier();
});