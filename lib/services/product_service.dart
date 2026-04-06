import 'package:shop_test/api/product_api.dart';
import 'package:shop_test/models/category.dart';
import 'package:shop_test/models/product.dart';
import 'package:shop_test/models/product_response.dart';

class ProductService {
  final ProductApi _productApi = ProductApi();

  Future<ProductResponse> getAll({int? limit, int? skip}) async {
    final data = await _productApi.getAll(limit: limit, skip: skip);
    return ProductResponse.fromJson(data);
  }

  Future<Product> getById(int id) async {
    final data = await _productApi.getById(id);
    return Product.fromJson(data);
  }

  Future<ProductResponse> search(String query) async {
    final data = await _productApi.search(query);
    return ProductResponse.fromJson(data);
  }

  Future<List<Category>> getCategories() async {
    final data = await _productApi.getCategories();
    return data
        .map((e) => Category.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<ProductResponse> getByCategory(String categorySlug) async {
    final data = await _productApi.getByCategory(categorySlug);
    return ProductResponse.fromJson(data);
  }

  Future<ProductResponse> sort({
    required String sortBy,
    required String order,
  }) async {
    final data = await _productApi.sort(sortBy: sortBy, order: order);
    return ProductResponse.fromJson(data);
  }
}
