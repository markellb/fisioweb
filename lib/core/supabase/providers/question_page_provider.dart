import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/question_page_model.dart';
import '../repositories/question_page_repository.dart';
import '../supabase_client.dart';

// Proveedor del repositorio de páginas de preguntas
final questionPageRepositoryProvider = Provider((ref) {
  final supabase = ref.watch(supabaseClientProvider);
  return QuestionPageRepository(supabase);
});

// Notifier para manejar las páginas de preguntas en memoria
class QuestionPageNotifier extends StateNotifier<List<QuestionPageModel>> {
  final QuestionPageRepository _repository;

  QuestionPageNotifier(this._repository) : super([]) {
    _loadQuestionPages(); // Carga inicial
    _listenToQuestionPages(); // Escucha cambios en tiempo real
  }

  // Cargar las páginas de preguntas una vez al iniciar
  Future<void> _loadQuestionPages() async {
    final questionPages = await _repository.getAll();
    state = questionPages;
  }

  // Escuchar cambios en la base de datos en tiempo real
  void _listenToQuestionPages() {
    _repository.streamAll().listen((data) {
      state = data; // 🔥 Mantiene el estado actualizado en tiempo real
    });
  }

  // Métodos para manejar las páginas de preguntas sin FutureBuilder
  List<QuestionPageModel> getAllQuestionPages() => state;

  List<QuestionPageModel> getQuestionPagesByTherapistId(String therapistId) {
    return state.where((questionPage) => questionPage.therapistId == therapistId).toList();
  }

  List<QuestionPageModel> getQuestionPagesByTherapistAndSpecialty(String therapistId, String specialtyId) {
    return state.where((questionPage) => 
        questionPage.therapistId == therapistId && 
        questionPage.specialtyId == specialtyId).toList();
  }

  QuestionPageModel? getQuestionPageById(String id) {
    try {
      return state.firstWhere((questionPage) => questionPage.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> addQuestionPage(QuestionPageModel questionPage) async {
    await _repository.create(questionPage);
  }

  Future<void> deleteQuestionPage(String id) async {
    await _repository.delete(id);
  }

  Future<void> updateQuestionPage(QuestionPageModel questionPage) async {
    await _repository.update(questionPage);
  }
}

// Proveedor del StateNotifier
final questionPageNotifierProvider =
    StateNotifierProvider<QuestionPageNotifier, List<QuestionPageModel>>((ref) {
  final repo = ref.watch(questionPageRepositoryProvider);
  return QuestionPageNotifier(repo);
}); 