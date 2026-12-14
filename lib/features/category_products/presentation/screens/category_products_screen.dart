import 'package:ecommerce_app/core/widgets/empty_view.dart';
import 'package:ecommerce_app/core/widgets/error_view.dart';
import 'package:ecommerce_app/features/category_products/presentation/cubit/category_products_cubit.dart';
import 'package:ecommerce_app/features/products/data/models/category_model.dart';
import 'package:ecommerce_app/features/products/presentation/widgets/products_grid.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class CategoryProductsScreen extends StatelessWidget {
  const CategoryProductsScreen({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category.name)),
      body: BlocBuilder<CategoryProductsCubit, CategoryProductsState>(
        builder: (context, state) {
          return switch (state) {
            CategoryProductsSuccess(:final products) => ProductsGrid(
              products: products,
              onProductTap: (product) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${product.title}: next step')),
                );
              },
            ),
            CategoryProductsError(:final error) => ErrorView(
              error: error,
              onRetry: () => context.read<CategoryProductsCubit>().getProducts(
                category.slug,
              ),
            ),
            CategoryProductsEmpty() => const EmptyView(
              message: 'No products in this category',
            ),
            _ => const Center(child: CircularProgressIndicator()),
          };
        },
      ),
    );
  }
}
