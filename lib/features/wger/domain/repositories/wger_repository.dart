import 'package:fisioapp/features/wger/data/models/exercise_model.dart';
import 'package:fisioapp/features/wger/data/models/muscle_model.dart';

abstract class WgerRepository {
  Future<List<Exercise>> getExercises();
  Future<List<Muscle>> getMuscles();
  Future<Exercise> getExercise(int id);
  Future<List<Exercise>> searchExercisesByName(String query);
  Future<List<Exercise>> getExercisesByPrimaryMuscle(int muscleId);
  Future<List<Exercise>> getExercisesBySecondaryMuscle(int muscleId);
  Future<Map<int, String>> getCategories();
  Future<Map<int, String>> getEquipment();
} 