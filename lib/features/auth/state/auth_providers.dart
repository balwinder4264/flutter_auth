import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../data/auth_api.dart';

final tokenProvider = StateProvider<String?>((ref) => null);

final loginProvider = FutureProvider.family<void, Map<String, String>>((
  ref,
  body,
) async {
  final token = await loginApi(body['email']!, body['password']!);
  ref.read(tokenProvider.notifier).state = token;
});

final meProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  final token = ref.watch(tokenProvider);
  if (token == null) throw Exception('No token');
  return meApi(token);
});
