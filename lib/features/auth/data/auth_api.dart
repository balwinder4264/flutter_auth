import '../../../core/api/api_client.dart';

Future<String> loginApi(String email, String password) async {
  final json = await apiPost(
    '/enter/auth/login',
    body: {'email': email, 'password': password},
  );

  // login response: { success: 1, token: "...", userId: "..." }
  if (json is Map && json['success'] == 1 && json['token'] != null) {
    return '${json['token']}';
  }
  throw Exception('Login failed');
}

Future<Map<String, dynamic>> meApi(String token) async {
  final json = await apiGet('/enter/user/me', token: token);

  // me response: { success: 1, data: {...} }
  if (json is Map && json['success'] == 1 && json['data'] is Map) {
    return Map<String, dynamic>.from(json['data']);
  }
  throw Exception('Failed to load profile');
}
