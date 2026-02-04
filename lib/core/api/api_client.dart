import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/env.dart';
import '../errors/app_error.dart';

String _join(String path) {
  if (path.startsWith('http')) return path;
  if (!path.startsWith('/')) path = '/$path';
  return '$apiBase$path';
}

Map<String, String> _headers({String? token, Map<String, String>? extra}) => {
  'Content-Type': 'application/json',
  'Accept': 'application/json',
  if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
  ...?extra,
};

dynamic _decode(String body) {
  if (body.isEmpty) return null;
  try {
    return jsonDecode(body);
  } catch (_) {
    return body;
  }
}

Never _fail(int status, dynamic json) {
  final msg = (json is Map)
      ? (json['message'] ??
            json['error'] ??
            json['msg'] ??
            (json['errors']?.toString()))
      : null;

  throw AppError(msg ?? 'API error ($status)', status: status, data: json);
}

Future<dynamic> apiGet(
  String path, {
  String? token,
  Map<String, String>? headers,
}) async {
  final res = await http.get(
    Uri.parse(_join(path)),
    headers: _headers(token: token, extra: headers),
  );

  final json = _decode(res.body);

  if (res.statusCode < 200 || res.statusCode >= 300)
    _fail(res.statusCode, json);
  return json;
}

Future<dynamic> apiPost(
  String path, {
  Object? body,
  String? token,
  Map<String, String>? headers,
}) async {
  final res = await http.post(
    Uri.parse(_join(path)),
    headers: _headers(token: token, extra: headers),
    body: body == null ? null : jsonEncode(body),
  );

  final json = _decode(res.body);

  if (res.statusCode < 200 || res.statusCode >= 300)
    _fail(res.statusCode, json);
  return json;
}
