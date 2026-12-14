import 'package:ecommerce_app/core/widgets/empty_view.dart';
import 'package:ecommerce_app/core/widgets/error_view.dart';
import 'package:ecommerce_app/features/category_products/presentation/cubit/category_products_cubit.dart';
import 'package:ecommerce_app/features/category_products/presentation/screens/category_products_screen.dart';
import 'package:ecommerce_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:ecommerce_app/features/home/presentation/widgets/categories_list.dart';
import 'package:ecommerce_app/features/home/presentation/widgets/home_header.dart';
import 'package:ecommerce_app/features/products/data/models/category_model.dart';
import 'package:ecommerce_app/features/products/data/repositories/products_repository.dart';
import 'package:ecommerce_app/features/products/presentation/widgets/products_grid.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openCategory(BuildContext context, CategoryModel category) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (context) => CategoryProductsCubit(
            repository: context.read<ProductsRepository>(),
          )..getProducts(category.slug),
          child: CategoryProductsScreen(category: category),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return switch (state) {
            HomeSuccess(:final categories, :final products) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HomeHeader(),
                CategoriesList(
                  categories: categories,
                  onSelected: (category) => _openCategory(context, category),
                ),
                Expanded(
                  child: ProductsGrid(
                    products: products,
                    onProductTap: (product) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${product.title}: next step')),
                      );
                    },
                  ),
                ),
              ],
            ),
            HomeError(:final error) => ErrorView(
              error: error,
              onRetry: () => context.read<HomeCubit>().getHomeData(),
            ),
            HomeEmpty() => const EmptyView(message: 'No products found'),
            _ => const Center(child: CircularProgressIndicator()),
          };
        },
      ),
    );
  }
}
