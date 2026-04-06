import 'package:shop_test/api/api_client.dart';

class ProductApi {
  final ApiClient _client = ApiClient.instance;

  Future<Map<String, dynamic>> getAll({int? limit, int? skip}) async {
    final response = await _client.get(
      '/products',
      queryParameters: {
        if (limit != null) 'limit': limit,
        if (skip != null) 'skip': skip,
      },
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getById(int id) async {
    final response = await _client.get('/products/$id');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> search(String query) async {
    final response = await _client.get(
      '/products/search',
      queryParameters: {'q': query},
    );
    return response.data as Map<String, dynamic>;
  }

  Future<List<dynamic>> getCategories() async {
    final response = await _client.get('/products/categories');
    return response.data as List<dynamic>;
  }

  Future<Map<String, dynamic>> getByCategory(String categorySlug) async {
    final response = await _client.get('/products/category/$categorySlug');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> sort({
    required String sortBy,
    required String order,
  }) async {
    final response = await _client.get(
      '/products',
      queryParameters: {'sortBy': sortBy, 'order': order},
    );
    return response.data as Map<String, dynamic>;
  }
}
