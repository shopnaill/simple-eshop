import 'package:flutter/foundation.dart';
import 'package:shop_test/models/category.dart' as models;
import 'package:shop_test/models/product.dart';
import 'package:shop_test/services/product_service.dart';

class CategoryProvider extends ChangeNotifier {
  final ProductService _productService = ProductService();

  List<models.Category> _categories = [];
  List<Product> _categoryProducts = [];
  bool _isLoading = false;
  bool _isLoadingProducts = false;
  String? _error;

  List<models.Category> get categories => _categories;
  List<Product> get categoryProducts => _categoryProducts;
  bool get isLoading => _isLoading;
  bool get isLoadingProducts => _isLoadingProducts;
  String? get error => _error;

  Future<void> fetchCategories() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _categories = await _productService.getCategories();
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchProductsByCategory(String categorySlug) async {
    _isLoadingProducts = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _productService.getByCategory(categorySlug);
      _categoryProducts = response.products;
    } catch (e) {
      _error = e.toString();
    }

    _isLoadingProducts = false;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
