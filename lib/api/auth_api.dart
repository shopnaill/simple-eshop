import 'package:shop_test/api/api_client.dart';

class AuthApi {
  final ApiClient _client = ApiClient.instance;

  Future<Map<String, dynamic>> login({
    required String username,
    required String password,
  }) async {
    final response = await _client.post(
      '/auth/login',
      data: {'username': username, 'password': password},
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getMe() async {
    final response = await _client.get('/auth/me');
    return response.data as Map<String, dynamic>;
  }
}
