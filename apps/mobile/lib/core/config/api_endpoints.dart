class ApiEndpoints {
  static const String baseUrl = 'http://127.0.0.1:3000';

  static const String signup = '/api/auth/signup';
  static const String login = '/api/auth/login';
  static const String logout = '/api/auth/logout';
  static const String me = '/api/auth/me';
  static const String refresh = '/api/auth/refresh';
  static const String analyticsSummary = '/api/analytics/summary';
  static const String transactions = '/api/transactions';
  static const String aiChat = '/api/ai/chat';

  static Uri uri(String path) => Uri.parse('$baseUrl$path');
}
