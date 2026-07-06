import 'package:mobile/features/auth/domain/entities/auth_session.dart';
import 'package:mobile/features/auth/domain/entities/auth_user.dart';

abstract class AuthRepository {
  Future<({AuthUser user, AuthSession session})> signup({
    required String fullName,
    required String email,
    required String password,
  });

  Future<({AuthUser user, AuthSession session})> login({
    required String email,
    required String password,
  });

  Future<AuthUser> getCurrentUser();

  Future<void> logout();

  Future<AuthSession> refresh();
}
