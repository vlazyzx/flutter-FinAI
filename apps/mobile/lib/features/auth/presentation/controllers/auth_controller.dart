import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/core/errors/failures.dart';
import 'package:mobile/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:mobile/features/auth/presentation/state/auth_state.dart';

class AuthController extends StateNotifier<AuthState> {
  AuthController(this._repository) : super(const AuthState.idle());

  final AuthRepository _repository;

  Future<bool> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    state = const AuthState.loading();

    try {
      final result = await _repository.signup(
        fullName: fullName,
        email: email,
        password: password,
      );
      state = AuthState.authenticated(result.user);
      return true;
    } on AppFailure catch (error) {
      state = AuthState.error(
        error.message,
        fieldErrors: error.fieldErrors,
      );
      return false;
    } catch (error) {
      state = AuthState.error(error.toString());
      return false;
    }
  }

  Future<bool> login({required String email, required String password}) async {
    state = const AuthState.loading();

    try {
      final result = await _repository.login(email: email, password: password);
      state = AuthState.authenticated(result.user);
      return true;
    } on AppFailure catch (error) {
      state = AuthState.error(
        error.message,
        fieldErrors: error.fieldErrors,
      );
      return false;
    } catch (error) {
      state = AuthState.error(error.toString());
      return false;
    }
  }

  Future<void> loadCurrentUser() async {
    state = const AuthState.loading();

    try {
      final user = await _repository.getCurrentUser();
      state = AuthState.authenticated(user);
    } on AppFailure {
      state = const AuthState.unauthenticated();
    } catch (_) {
      state = const AuthState.unauthenticated();
    }
  }

  Future<void> logout() async {
    await _repository.logout();
    state = const AuthState.unauthenticated();
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl();
});

final authControllerProvider =
    StateNotifierProvider<AuthController, AuthState>((ref) {
      return AuthController(ref.watch(authRepositoryProvider));
    });
