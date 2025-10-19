import 'package:fisioapp/data/startup_data.dart';
import 'package:fisioapp/models/therapist.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


//  Los Providers se usan para manejar estados y variables que son dinámicas, que van cambiando en la app y están interconectados entre las distintas pantallas
//  Usaremos riverpod, que es un tipo de Provider, pero una versión más moderna y conveniente
//  Los providers tienen 'consumers'

//  Tipicamente se termina llamando con 'Notifier' a la clase del StateNotifierProvider que hemos creado
//  Tenemos que decir el tipo de variable que vamos a manejar en el provider indicado entre <>
class TherapistsNotifier extends StateNotifier<List<Therapist>> {
  //  Hay que definir el estado inicial de el provider y los métodos que lo harán cambiar
  //  Constructor: Le pasamos en super(..) la data que queremos inicializar. En este caso inicializamos un empty list
  TherapistsNotifier() : super(mockTherapists);

  void addTherapist(Therapist therapist) {
    state = [...state, therapist];
  }

  void updateTherapist(Therapist updatedTherapist) {
    state = state.map((therapist) {
      return therapist.id == updatedTherapist.id ? updatedTherapist : therapist;
    }).toList();
  }

  void removeTherapist(String therapistId) {
    state = state.where((therapist) => therapist.id != therapistId).toList();
  }

  Therapist? getTherapistById(String id) {
    try {
      return state.firstWhere((therapist) => therapist.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Therapist> getTherapistsBySpecialty(String specialty) {
    return state.where((therapist) => 
      therapist.specialties.contains(specialty)).toList();
  }

  List<Therapist> getTherapistsByCity(String city) {
    return state.where((therapist) => 
      therapist.city.toLowerCase() == city.toLowerCase()).toList();
  }

  List<Therapist> getTherapistsByRating(double minRating) {
    return state.where((therapist) => 
      therapist.rating! >= minRating).toList();
  }
} 

//  StateNotifierProvider es mejor que Provider para usar datos que va cambiando
//  Siempre vamos a crear una función que nos devuelve ref de tipo ProviderRef<Object?>
//  Hay que definir el tipo de variable que devuelve con return y el tipo de variables que maneja el propio Provider entre <>
final therapistsProvider =
    StateNotifierProvider<TherapistsNotifier, List<Therapist>>((ref) {
  return TherapistsNotifier();
});
