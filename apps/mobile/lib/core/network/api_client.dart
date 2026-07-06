import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiClient {
  const ApiClient({this.accessToken});

  final String? accessToken;

  Map<String, String> _headers({Map<String, String>? extraHeaders}) {
    return {
      'Content-Type': 'application/json',
      if (accessToken != null && accessToken!.isNotEmpty)
        'Authorization': 'Bearer $accessToken',
      ...?extraHeaders,
    };
  }

  Future<Map<String, dynamic>> get(
    Uri uri, {
    Map<String, String>? headers,
  }) async {
    final response = await http.get(uri, headers: _headers(extraHeaders: headers));
    return _decode(response);
  }

  Future<Map<String, dynamic>> post(
    Uri uri, {
    Map<String, dynamic>? body,
    Map<String, String>? headers,
  }) async {
    final response = await http.post(
      uri,
      headers: _headers(extraHeaders: headers),
      body: jsonEncode(body ?? <String, dynamic>{}),
    );
    return _decode(response);
  }

  Map<String, dynamic> _decode(http.Response response) {
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    return {
      'statusCode': response.statusCode,
      'body': decoded,
    };
  }
}
