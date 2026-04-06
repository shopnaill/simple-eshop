import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shop_test/providers/providers.dart';
import 'package:shop_test/routes.dart';
import 'package:shop_test/widgets/error_widget.dart';
import 'package:shop_test/widgets/loading_shimmer.dart';
import 'package:shop_test/widgets/product_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _scrollController = ScrollController();
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    Future.microtask(() {
      ref.read(productProvider).fetchProducts(refresh: true);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(productProvider).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.search),
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: [
          _buildProductList(),
          _buildCategoriesPlaceholder(),
          _buildCartPlaceholder(),
          _buildProfilePlaceholder(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          if (index == 1) {
            Navigator.pushNamed(context, AppRoutes.categories);
          } else if (index == 2) {
            Navigator.pushNamed(context, AppRoutes.cart);
          } else if (index == 3) {
            Navigator.pushNamed(context, AppRoutes.profile);
          } else {
            setState(() => _currentIndex = index);
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.category_outlined),
            selectedIcon: Icon(Icons.category),
            label: 'Categories',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_cart_outlined),
            selectedIcon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildProductList() {
    final product = ref.watch(productProvider);

    if (product.isLoading && product.products.isEmpty) {
      return const LoadingShimmer();
    }

    if (product.error != null && product.products.isEmpty) {
      return AppErrorWidget(
        message: product.error!,
        onRetry: () => ref.read(productProvider).fetchProducts(refresh: true),
      );
    }

    return RefreshIndicator(
      onRefresh: () => ref.read(productProvider).fetchProducts(refresh: true),
      child: GridView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.65,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: product.products.length + (product.isLoadingMore ? 2 : 0),
        itemBuilder: (context, index) {
          if (index >= product.products.length) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            );
          }

          final item = product.products[index];
          return ProductCard(
            product: item,
            onTap: () => Navigator.pushNamed(
              context,
              AppRoutes.productDetail,
              arguments: item.id,
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategoriesPlaceholder() => const SizedBox.shrink();
  Widget _buildCartPlaceholder() => const SizedBox.shrink();
  Widget _buildProfilePlaceholder() => const SizedBox.shrink();
}
