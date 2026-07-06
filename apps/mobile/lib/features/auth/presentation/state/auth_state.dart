import 'package:mobile/features/auth/domain/entities/auth_user.dart';

class AuthState {
  const AuthState({
    required this.status,
    this.user,
    this.message,
    this.fieldErrors,
  });

  final AuthStatus status;
  final AuthUser? user;
  final String? message;
  final Map<String, List<String>>? fieldErrors;

  const AuthState.idle() : this(status: AuthStatus.idle);
  const AuthState.loading() : this(status: AuthStatus.loading);
  const AuthState.unauthenticated()
    : this(status: AuthStatus.unauthenticated);

  const AuthState.authenticated(AuthUser user)
    : this(status: AuthStatus.authenticated, user: user);

  const AuthState.error(String message, {Map<String, List<String>>? fieldErrors})
    : this(
        status: AuthStatus.error,
        message: message,
        fieldErrors: fieldErrors,
      );
}

enum AuthStatus { idle, loading, authenticated, unauthenticated, error }
