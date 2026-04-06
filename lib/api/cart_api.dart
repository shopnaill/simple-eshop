import 'package:shop_test/api/api_client.dart';

class CartApi {
  final ApiClient _client = ApiClient.instance;

  Future<Map<String, dynamic>> getAll() async {
    final response = await _client.get('/carts');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getById(int id) async {
    final response = await _client.get('/carts/$id');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getUserCart(int userId) async {
    final response = await _client.get('/carts/user/$userId');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> addToCart({
    required int userId,
    required List<Map<String, dynamic>> products,
  }) async {
    final response = await _client.post(
      '/carts/add',
      data: {'userId': userId, 'products': products},
    );
    return response.data as Map<String, dynamic>;
  }
}
