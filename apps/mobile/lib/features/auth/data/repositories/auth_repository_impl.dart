import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mobile/core/storage/token_storage.dart';
import 'package:mobile/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:mobile/features/auth/data/models/login_request_model.dart';
import 'package:mobile/features/auth/data/models/register_request_model.dart';
import 'package:mobile/features/auth/domain/entities/auth_session.dart';
import 'package:mobile/features/auth/domain/entities/auth_user.dart';
import 'package:mobile/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    AuthRemoteDatasource? remoteDatasource,
    TokenStorage? tokenStorage,
  }) : _tokenStorage = tokenStorage ??
           const TokenStorage(FlutterSecureStorage()),
       _remoteDatasource =
           remoteDatasource ?? AuthRemoteDatasource(tokenStorage: tokenStorage);

  final TokenStorage _tokenStorage;
  final AuthRemoteDatasource _remoteDatasource;

  @override
  Future<({AuthUser user, AuthSession session})> signup({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final response = await _remoteDatasource.signup(
      RegisterRequestModel(fullName: fullName, email: email, password: password),
    );

    await _tokenStorage.saveTokens(
      accessToken: response.session.accessToken,
      refreshToken: response.session.refreshToken,
    );

    return (user: response.user.toEntity(), session: response.session.toEntity());
  }

  @override
  Future<({AuthUser user, AuthSession session})> login({
    required String email,
    required String password,
  }) async {
    final response = await _remoteDatasource.login(
      LoginRequestModel(email: email, password: password),
    );

    await _tokenStorage.saveTokens(
      accessToken: response.session.accessToken,
      refreshToken: response.session.refreshToken,
    );

    return (user: response.user.toEntity(), session: response.session.toEntity());
  }

  @override
  Future<AuthUser> getCurrentUser() async {
    final user = await _remoteDatasource.getMe();
    return user.toEntity();
  }

  @override
  Future<void> logout() async {
    final refreshToken = await _tokenStorage.readRefreshToken();

    if (refreshToken != null && refreshToken.isNotEmpty) {
      await _remoteDatasource.logout(refreshToken);
    }

    await _tokenStorage.clear();
  }

  @override
  Future<AuthSession> refresh() async {
    final refreshToken = await _tokenStorage.readRefreshToken();

    if (refreshToken == null || refreshToken.isEmpty) {
      throw Exception('No refresh token available');
    }

    final session = await _remoteDatasource.refresh(refreshToken);

    await _tokenStorage.saveTokens(
      accessToken: session.accessToken,
      refreshToken: session.refreshToken,
    );

    return session.toEntity();
  }
}
