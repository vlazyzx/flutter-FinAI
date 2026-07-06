class AppFailure implements Exception {
  const AppFailure(this.message, {this.code, this.fieldErrors});

  final String message;
  final String? code;
  final Map<String, List<String>>? fieldErrors;

  @override
  String toString() => message;
}
