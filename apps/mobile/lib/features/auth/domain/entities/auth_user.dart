class AuthUser {
  const AuthUser({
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
}
