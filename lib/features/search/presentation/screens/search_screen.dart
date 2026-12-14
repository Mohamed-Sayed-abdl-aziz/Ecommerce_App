import 'package:ecommerce_app/core/widgets/empty_view.dart';
import 'package:ecommerce_app/core/widgets/error_view.dart';
import 'package:ecommerce_app/features/product_details/presentation/screens/product_details_screen.dart';
import 'package:ecommerce_app/features/products/data/repositories/products_repository.dart';
import 'package:ecommerce_app/features/products/presentation/widgets/products_grid.dart';
import 'package:ecommerce_app/features/search/presentation/cubit/search_cubit.dart';
import 'package:ecommerce_app/features/search/presentation/widgets/search_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  static Widget create() {
    return BlocProvider(
      create: (context) =>
          SearchCubit(repository: context.read<ProductsRepository>()),
      child: const SearchScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: SearchField(
          onChanged: context.read<SearchCubit>().onQueryChanged,
        ),
      ),
      body: BlocBuilder<SearchCubit, SearchState>(
        builder: (context, state) {
          return switch (state) {
            SearchSuccess(:final products) => ProductsGrid(
              products: products,
              onProductTap: (product) =>
                  ProductDetailsScreen.open(context, product),
            ),
            SearchLoading() => const Center(child: CircularProgressIndicator()),
            SearchEmpty() => const EmptyView(message: 'No products found'),
            SearchError(:final error) => ErrorView(
              error: error,
              onRetry: () => context.read<SearchCubit>().retry(),
            ),
            // SearchInitial
            _ => const EmptyView(message: 'Type a product name to search'),
          };
        },
      ),
    );
  }
}
