import 'package:shop_test/api/api_client.dart';

class UserApi {
  final ApiClient _client = ApiClient.instance;

  Future<Map<String, dynamic>> getAll() async {
    final response = await _client.get('/users');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getById(int id) async {
    final response = await _client.get('/users/$id');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> search(String query) async {
    final response = await _client.get(
      '/users/search',
      queryParameters: {'q': query},
    );
    return response.data as Map<String, dynamic>;
  }
}
