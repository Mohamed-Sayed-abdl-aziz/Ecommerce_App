import 'package:ecommerce_app/core/utils/app_images.dart';
import 'package:ecommerce_app/features/favourite/presentation/cubit/favourite_cubit.dart';
import 'package:ecommerce_app/features/product_details/presentation/screens/product_details_screen.dart';
import 'package:ecommerce_app/features/products/presentation/widgets/products_grid.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Favourite')),
      body: BlocBuilder<FavouriteCubit, FavouriteState>(
        buildWhen: (previous, current) => current is! FavouriteError,
        builder: (context, state) {
          return switch (state) {
            FavouriteSuccess(:final products) => ProductsGrid(
              products: products,
              onProductTap: (product) =>
                  ProductDetailsScreen.open(context, product),
            ),
            FavouriteEmpty() => const _EmptyFavourite(),
            // Initial
            _ => const SizedBox.shrink(),
          };
        },
      ),
    );
  }
}

class _EmptyFavourite extends StatelessWidget {
  const _EmptyFavourite();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(AppImages.emptyFavourite, width: 100),
          const SizedBox(height: 16),
          const Text(
            'There are no products in your\nfavourite list',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
