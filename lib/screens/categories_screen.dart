import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shop_test/providers/providers.dart';
import 'package:shop_test/routes.dart';
import 'package:shop_test/utils/extensions.dart';
import 'package:shop_test/widgets/error_widget.dart';
import 'package:shop_test/widgets/loading_shimmer.dart';
import 'package:shop_test/widgets/product_card.dart';

class CategoriesScreen extends ConsumerStatefulWidget {
  const CategoriesScreen({super.key});

  @override
  ConsumerState<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends ConsumerState<CategoriesScreen> {
  String? _selectedCategorySlug;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(categoryProvider).fetchCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    final categoryVM = ref.watch(categoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(_selectedCategorySlug?.capitalizeWords ?? 'Categories'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (_selectedCategorySlug != null) {
              setState(() => _selectedCategorySlug = null);
            } else {
              Navigator.pop(context);
            }
          },
        ),
      ),
      body: _selectedCategorySlug != null
          ? _buildCategoryProducts(categoryVM)
          : _buildCategoryList(categoryVM),
    );
  }

  Widget _buildCategoryList(categoryVM) {
    if (categoryVM.isLoading) {
      return const ShimmerList();
    }

    if (categoryVM.error != null) {
      return AppErrorWidget(
        message: categoryVM.error!,
        onRetry: () => ref.read(categoryProvider).fetchCategories(),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: categoryVM.categories.length,
      itemBuilder: (context, index) {
        final category = categoryVM.categories[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: context.colorScheme.primaryContainer,
              child: Text(
                category.name.isNotEmpty ? category.name[0].toUpperCase() : '?',
                style: TextStyle(
                  color: context.colorScheme.onPrimaryContainer,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            title: Text(
              category.name,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              setState(() => _selectedCategorySlug = category.slug);
              ref.read(categoryProvider).fetchProductsByCategory(category.slug);
            },
          ),
        );
      },
    );
  }

  Widget _buildCategoryProducts(categoryVM) {
    if (categoryVM.isLoadingProducts) {
      return const LoadingShimmer();
    }

    if (categoryVM.error != null) {
      return AppErrorWidget(
        message: categoryVM.error!,
        onRetry: () => ref
            .read(categoryProvider)
            .fetchProductsByCategory(_selectedCategorySlug!),
      );
    }

    if (categoryVM.categoryProducts.isEmpty) {
      return const Center(child: Text('No products in this category'));
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.65,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: categoryVM.categoryProducts.length,
      itemBuilder: (context, index) {
        final product = categoryVM.categoryProducts[index];
        return ProductCard(
          product: product,
          onTap: () => Navigator.pushNamed(
            context,
            AppRoutes.productDetail,
            arguments: product.id,
          ),
        );
      },
    );
  }
}
