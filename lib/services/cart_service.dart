import 'package:shop_test/api/cart_api.dart';
import 'package:shop_test/models/cart.dart';

class CartService {
  final CartApi _cartApi = CartApi();

  Future<Cart> getById(int id) async {
    final data = await _cartApi.getById(id);
    return Cart.fromJson(data);
  }

  Future<List<Cart>> getUserCarts(int userId) async {
    final data = await _cartApi.getUserCart(userId);
    final carts = data['carts'] as List<dynamic>? ?? [];
    return carts.map((e) => Cart.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Cart> addToCart({
    required int userId,
    required List<Map<String, dynamic>> products,
  }) async {
    final data = await _cartApi.addToCart(userId: userId, products: products);
    return Cart.fromJson(data);
  }
}
