import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/wger_repository_impl.dart';
import '../../domain/repositories/wger_repository.dart';

final wgerRepositoryProvider = Provider<WgerRepository>((ref) {
  final repository = WgerRepositoryImpl();
  ref.onDispose(() {
    repository.dispose();
  });
  return repository;
}); 