import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shop_test/providers/auth_provider.dart';
import 'package:shop_test/providers/cart_provider.dart';
import 'package:shop_test/providers/category_provider.dart';
import 'package:shop_test/providers/product_provider.dart';
import 'package:shop_test/providers/user_provider.dart';

final authProvider = ChangeNotifierProvider<AuthProvider>(
  (ref) => AuthProvider(),
);

final productProvider = ChangeNotifierProvider<ProductProvider>(
  (ref) => ProductProvider(),
);

final categoryProvider = ChangeNotifierProvider<CategoryProvider>(
  (ref) => CategoryProvider(),
);

final cartProvider = ChangeNotifierProvider<CartProvider>(
  (ref) => CartProvider(),
);

final userProvider = ChangeNotifierProvider<UserProvider>(
  (ref) => UserProvider(),
);
