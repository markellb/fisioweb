import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/question_option_model.dart';
import '../repositories/question_option_repository.dart';
import '../supabase_client.dart';

// Proveedor del repositorio de opciones de preguntas
final questionOptionRepositoryProvider = Provider((ref) {
  final supabase = ref.watch(supabaseClientProvider);
  return QuestionOptionRepository(supabase);
});

// Notifier para manejar las opciones de preguntas en memoria
class QuestionOptionNotifier extends StateNotifier<List<QuestionOptionModel>> {
  final QuestionOptionRepository _repository;

  QuestionOptionNotifier(this._repository) : super([]) {
    _loadQuestionOptions(); // Carga inicial
    _listenToQuestionOptions(); // Escucha cambios en tiempo real
  }

  // Cargar las opciones de preguntas una vez al iniciar
  Future<void> _loadQuestionOptions() async {
    final questionOptions = await _repository.getAll();
    state = questionOptions;
  }

  // Escuchar cambios en la base de datos en tiempo real
  void _listenToQuestionOptions() {
    _repository.streamAll().listen((data) {
      state = data; // 🔥 Mantiene el estado actualizado en tiempo real
    });
  }

  // Métodos para manejar las opciones de preguntas sin FutureBuilder
  List<QuestionOptionModel> getAllQuestionOptions() => state;

  List<QuestionOptionModel> getQuestionOptionsByQuestionPageId(String questionPageId) {
    return state.where((questionOption) => questionOption.questionPageId == questionPageId).toList();
  }

  QuestionOptionModel? getQuestionOptionById(String id) {
    try {
      return state.firstWhere((questionOption) => questionOption.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> addQuestionOption(QuestionOptionModel questionOption) async {
    await _repository.create(questionOption);
  }

  Future<void> deleteQuestionOption(String id) async {
    await _repository.delete(id);
  }

  Future<void> updateQuestionOption(QuestionOptionModel questionOption) async {
    await _repository.update(questionOption);
  }
}

// Proveedor del StateNotifier
final questionOptionNotifierProvider =
    StateNotifierProvider<QuestionOptionNotifier, List<QuestionOptionModel>>((ref) {
  final repo = ref.watch(questionOptionRepositoryProvider);
  return QuestionOptionNotifier(repo);
}); 