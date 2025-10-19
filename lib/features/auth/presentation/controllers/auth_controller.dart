import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/repositories/auth_repository.dart';

final authRepositoryProvider = Provider<IAuthRepository>((ref) {
  return AuthRepository(Supabase.instance.client);
});

final authControllerProvider = StateNotifierProvider<AuthController, AsyncValue<User?>>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthController(repository);
});

class AuthController extends StateNotifier<AsyncValue<User?>> {
  final IAuthRepository _repository;
  
  AuthController(this._repository) : super(const AsyncValue.loading()) {
    _init();
  }
  
  void _init() {
    _repository.authStateChanges.listen((event) {
      state = AsyncValue.data(event.session?.user);
    });
  }
  
  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      state = const AsyncValue.loading();
      final user = await _repository.signInWithEmail(
        email: email,
        password: password,
      );
      
      if (user != null) {
        final isVerified = await _repository.isEmailVerified();
        if (!isVerified) {
          await _repository.signOut();
          throw Exception('Por favor, verifica tu correo electrónico antes de iniciar sesión.');
        }
      }
      
      state = AsyncValue.data(user);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }
  
  Future<void> signInWithGoogle() async {
    try {
      state = const AsyncValue.loading();
      final user = await _repository.signInWithGoogle();
      state = AsyncValue.data(user);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }
  
  Future<void> signInWithApple() async {
    try {
      state = const AsyncValue.loading();
      final user = await _repository.signInWithApple();
      state = AsyncValue.data(user);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }
  
  Future<void> signUp({
    required String email,
    required String password,
  }) async {
    try {
      state = const AsyncValue.loading();
      final user = await _repository.signUp(
        email: email,
        password: password,
      );
      
      if (user != null) {
        // Forzar cierre de sesión después del registro
        await _repository.signOut();
        state = const AsyncValue.data(null);
        throw Exception(
          'Por favor, verifica tu correo electrónico. Te hemos enviado un enlace de confirmación.',
        );
      }
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }
  
  Future<void> resendVerificationEmail() async {
    try {
      await _repository.resendVerificationEmail();
    } catch (e) {
      rethrow;
    }
  }
  
  Future<void> signOut() async {
    try {
      state = const AsyncValue.loading();
      await _repository.signOut();
      state = const AsyncValue.data(null);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }
} 