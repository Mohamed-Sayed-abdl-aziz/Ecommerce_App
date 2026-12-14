import 'package:ecommerce_app/core/utils/app_images.dart';
import 'package:ecommerce_app/core/widgets/empty_view.dart';
import 'package:ecommerce_app/core/widgets/error_view.dart';
import 'package:ecommerce_app/features/category_products/presentation/cubit/category_products_cubit.dart';
import 'package:ecommerce_app/features/product_details/presentation/screens/product_details_screen.dart';
import 'package:ecommerce_app/features/products/data/models/category_model.dart';
import 'package:ecommerce_app/features/products/presentation/widgets/products_grid.dart';
import 'package:ecommerce_app/features/search/presentation/screens/search_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class CategoryProductsScreen extends StatelessWidget {
  const CategoryProductsScreen({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
        actions: [
          IconButton(
            icon: Image.asset(AppImages.searchIcon, width: 22, height: 22),
            onPressed: () => Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => SearchScreen.create())),
          ),
        ],
      ),
      body: BlocBuilder<CategoryProductsCubit, CategoryProductsState>(
        builder: (context, state) {
          return switch (state) {
            CategoryProductsSuccess(:final products) => ProductsGrid(
              products: products,
              onProductTap: (product) =>
                  ProductDetailsScreen.open(context, product),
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
