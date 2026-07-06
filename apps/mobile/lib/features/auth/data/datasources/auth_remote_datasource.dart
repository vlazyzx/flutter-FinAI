import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mobile/core/config/api_endpoints.dart';
import 'package:mobile/core/errors/failures.dart';
import 'package:mobile/core/network/api_client.dart';
import 'package:mobile/core/storage/token_storage.dart';
import 'package:mobile/features/auth/data/models/auth_session_model.dart';
import 'package:mobile/features/auth/data/models/auth_user_model.dart';
import 'package:mobile/features/auth/data/models/login_request_model.dart';
import 'package:mobile/features/auth/data/models/register_request_model.dart';

class AuthRemoteDatasource {
  AuthRemoteDatasource({TokenStorage? tokenStorage})
    : _tokenStorage = tokenStorage ??
          const TokenStorage(FlutterSecureStorage());

  final TokenStorage _tokenStorage;

  Future<({AuthUserModel user, AuthSessionModel session})> signup(
    RegisterRequestModel request,
  ) async {
    final response = await const ApiClient().post(
      ApiEndpoints.uri(ApiEndpoints.signup),
      body: request.toJson(),
    );

    return _parseAuthResponse(response);
  }

  Future<({AuthUserModel user, AuthSessionModel session})> login(
    LoginRequestModel request,
  ) async {
    final response = await const ApiClient().post(
      ApiEndpoints.uri(ApiEndpoints.login),
      body: request.toJson(),
    );

    return _parseAuthResponse(response);
  }

  Future<AuthUserModel> getMe() async {
    final accessToken = await _tokenStorage.readAccessToken();
    final response = await ApiClient(accessToken: accessToken).get(
      ApiEndpoints.uri(ApiEndpoints.me),
    );

    final statusCode = response['statusCode'] as int;
    final body = response['body'] as Map<String, dynamic>;

    if (statusCode >= 400) {
      throw _mapFailure(body);
    }

    return AuthUserModel.fromJson(body['data']['user'] as Map<String, dynamic>);
  }

  Future<void> logout(String refreshToken) async {
    final accessToken = await _tokenStorage.readAccessToken();
    final response = await ApiClient(accessToken: accessToken).post(
      ApiEndpoints.uri(ApiEndpoints.logout),
      body: {'refreshToken': refreshToken},
    );

    final statusCode = response['statusCode'] as int;
    final body = response['body'] as Map<String, dynamic>;

    if (statusCode >= 400) {
      throw _mapFailure(body);
    }
  }

  Future<AuthSessionModel> refresh(String refreshToken) async {
    final response = await const ApiClient().post(
      ApiEndpoints.uri(ApiEndpoints.refresh),
      body: {'refreshToken': refreshToken},
    );

    final statusCode = response['statusCode'] as int;
    final body = response['body'] as Map<String, dynamic>;

    if (statusCode >= 400) {
      throw _mapFailure(body);
    }

    return AuthSessionModel.fromJson(
      body['data']['tokens'] as Map<String, dynamic>,
    );
  }

  ({AuthUserModel user, AuthSessionModel session}) _parseAuthResponse(
    Map<String, dynamic> response,
  ) {
    final statusCode = response['statusCode'] as int;
    final body = response['body'] as Map<String, dynamic>;

    if (statusCode >= 400) {
      throw _mapFailure(body);
    }

    return (
      user: AuthUserModel.fromJson(body['data']['user'] as Map<String, dynamic>),
      session: AuthSessionModel.fromJson(
        body['data']['tokens'] as Map<String, dynamic>,
      ),
    );
  }

  AppFailure _mapFailure(Map<String, dynamic> body) {
    final error = body['error'] as Map<String, dynamic>?;
    final fieldErrorsRaw = error?['fields'] as Map<String, dynamic>?;

    return AppFailure(
      body['message'] as String? ?? 'Request failed',
      code: error?['code'] as String?,
      fieldErrors: fieldErrorsRaw?.map(
        (key, value) => MapEntry(
          key,
          ((value as List?) ?? const []).map((item) => '$item').toList(),
        ),
      ),
    );
  }
}
