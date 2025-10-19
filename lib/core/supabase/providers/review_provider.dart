import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/review_model.dart';
import '../repositories/review_repository.dart';
import '../supabase_client.dart';

final reviewRepositoryProvider = Provider((ref) {
  final supabase = ref.watch(supabaseClientProvider);
  return ReviewRepository(supabase);
});

class ReviewNotifier extends StateNotifier<List<ReviewModel>> {
  final ReviewRepository _repository;

  ReviewNotifier(this._repository) : super([]) {
    _loadReviews();
    _listenToReviews();
  }

  Future<void> _loadReviews() async {
    final reviews = await _repository.getAll();
    state = reviews;
  }

  void _listenToReviews() {
    _repository.streamAll().listen((data) {
      state = data;
    });
  }

  List<ReviewModel> getAllReviews() => state;

  List<ReviewModel> getReviewsByTherapist(String therapistId) {
    return state.where((review) => review.therapistId == therapistId).toList();
  }

  List<ReviewModel> getReviewsByPacient(String pacientId) {
    return state.where((review) => review.pacientId == pacientId).toList();
  }

  List<ReviewModel> getReviewsByRating(int rating) {
    return state.where((review) => review.rating == rating).toList();
  }

  Future<void> addReview(ReviewModel review) async {
    await _repository.create(review);
  }

  Future<void> deleteReview(String id) async {
    await _repository.delete(id);
  }

  Future<void> updateReview(ReviewModel review) async {
    await _repository.update(review);
  }
}

final reviewNotifierProvider =
    StateNotifierProvider<ReviewNotifier, List<ReviewModel>>((ref) {
  final repo = ref.watch(reviewRepositoryProvider);
  return ReviewNotifier(repo);
}); 