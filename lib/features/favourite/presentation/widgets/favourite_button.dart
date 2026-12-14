import 'package:ecommerce_app/core/utils/app_colors.dart';
import 'package:ecommerce_app/features/favourite/presentation/cubit/favourite_cubit.dart';
import 'package:ecommerce_app/features/products/data/models/product_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class FavouriteButton extends StatelessWidget {
  const FavouriteButton({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final isFavourite = context.select<FavouriteCubit, bool>(
      (cubit) => cubit.isFavourite(product.id),
    );

    return IconButton(
      onPressed: () => context.read<FavouriteCubit>().toggleFavourite(product),
      icon: Icon(
        isFavourite ? Icons.favorite : Icons.favorite_border,
        color: isFavourite ? AppColors.primaryColor : AppColors.secondaryColor,
      ),
    );
  }
}
