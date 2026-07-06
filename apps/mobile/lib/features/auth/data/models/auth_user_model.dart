import 'package:mobile/features/auth/domain/entities/auth_user.dart';

class AuthUserModel {
  const AuthUserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.avatarUrl,
    required this.currency,
    required this.timezone,
    required this.theme,
    required this.notificationsEnabled,
    required this.onboardingCompleted,
    required this.lastLoginAt,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String fullName;
  final String email;
  final String? avatarUrl;
  final String currency;
  final String timezone;
  final String theme;
  final bool notificationsEnabled;
  final bool onboardingCompleted;
  final DateTime? lastLoginAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  factory AuthUserModel.fromJson(Map<String, dynamic> json) {
    return AuthUserModel(
      id: json['id'] as String,
      fullName: json['fullName'] as String,
      email: json['email'] as String,
      avatarUrl: json['avatarUrl'] as String?,
      currency: json['currency'] as String,
      timezone: json['timezone'] as String,
      theme: json['theme'] as String,
      notificationsEnabled: json['notificationsEnabled'] as bool,
      onboardingCompleted: json['onboardingCompleted'] as bool,
      lastLoginAt: json['lastLoginAt'] != null
          ? DateTime.parse(json['lastLoginAt'] as String)
          : null,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  AuthUser toEntity() {
    return AuthUser(
      id: id,
      fullName: fullName,
      email: email,
      avatarUrl: avatarUrl,
      currency: currency,
      timezone: timezone,
      theme: theme,
      notificationsEnabled: notificationsEnabled,
      onboardingCompleted: onboardingCompleted,
      lastLoginAt: lastLoginAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
