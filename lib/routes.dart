import 'package:flutter/material.dart';
import 'package:shop_test/screens/cart_screen.dart';
import 'package:shop_test/screens/categories_screen.dart';
import 'package:shop_test/screens/home_screen.dart';
import 'package:shop_test/screens/login_screen.dart';
import 'package:shop_test/screens/product_detail_screen.dart';
import 'package:shop_test/screens/profile_screen.dart';
import 'package:shop_test/screens/search_screen.dart';
import 'package:shop_test/screens/splash_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/splash';
  static const String login = '/login';
  static const String home = '/home';
  static const String productDetail = '/product-detail';
  static const String categories = '/categories';
  static const String cart = '/cart';
  static const String profile = '/profile';
  static const String search = '/search';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case productDetail:
        final productId = settings.arguments as int;
        return MaterialPageRoute(
          builder: (_) => ProductDetailScreen(productId: productId),
        );
      case categories:
        return MaterialPageRoute(builder: (_) => const CategoriesScreen());
      case cart:
        return MaterialPageRoute(builder: (_) => const CartScreen());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case search:
        return MaterialPageRoute(builder: (_) => const SearchScreen());
      default:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
    }
  }
}
