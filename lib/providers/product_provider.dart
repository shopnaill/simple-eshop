import 'package:flutter/foundation.dart';
import 'package:shop_test/models/product.dart';
import 'package:shop_test/services/product_service.dart';
import 'package:shop_test/utils/constants.dart';

class ProductProvider extends ChangeNotifier {
  final ProductService _productService = ProductService();

  List<Product> _products = [];
  Product? _selectedProduct;
  bool _isLoading = false;
  bool _isLoadingMore = false;
  String? _error;
  int _total = 0;
  int _skip = 0;

  List<Product> get products => _products;
  Product? get selectedProduct => _selectedProduct;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  String? get error => _error;
  bool get hasMore => _skip < _total;

  Future<void> fetchProducts({bool refresh = false}) async {
    if (refresh) {
      _skip = 0;
      _products = [];
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _productService.getAll(
        limit: AppConstants.pageSize,
        skip: _skip,
      );
      _products = response.products;
      _total = response.total;
      _skip = response.skip + response.limit;
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadMore() async {
    if (_isLoadingMore || !hasMore) return;

    _isLoadingMore = true;
    notifyListeners();

    try {
      final response = await _productService.getAll(
        limit: AppConstants.pageSize,
        skip: _skip,
      );
      _products.addAll(response.products);
      _total = response.total;
      _skip = response.skip + response.limit;
    } catch (e) {
      _error = e.toString();
    }

    _isLoadingMore = false;
    notifyListeners();
  }

  Future<void> fetchProductById(int id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _selectedProduct = await _productService.getById(id);
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> searchProducts(String query) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _productService.search(query);
      _products = response.products;
      _total = response.total;
      _skip = response.total; // no pagination for search
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void clearSelectedProduct() {
    _selectedProduct = null;
  }
}
