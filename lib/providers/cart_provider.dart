import 'package:flutter/foundation.dart';
import 'package:shop_test/models/cart.dart';
import 'package:shop_test/services/cart_service.dart';

class CartProvider extends ChangeNotifier {
  final CartService _cartService = CartService();

  List<Cart> _carts = [];
  Cart? _currentCart;
  bool _isLoading = false;
  String? _error;

  List<Cart> get carts => _carts;
  Cart? get currentCart => _currentCart;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchUserCarts(int userId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _carts = await _cartService.getUserCarts(userId);
      if (_carts.isNotEmpty) {
        _currentCart = _carts.first;
      }
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addToCart({
    required int userId,
    required int productId,
    int quantity = 1,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _currentCart = await _cartService.addToCart(
        userId: userId,
        products: [
          {'id': productId, 'quantity': quantity},
        ],
      );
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
}
