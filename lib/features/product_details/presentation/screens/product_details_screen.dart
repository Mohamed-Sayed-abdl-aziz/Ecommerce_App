import 'package:ecommerce_app/core/utils/app_colors.dart';
import 'package:ecommerce_app/features/favourite/presentation/widgets/favourite_button.dart';
import 'package:ecommerce_app/features/product_details/presentation/widgets/product_images_slider.dart';
import 'package:ecommerce_app/features/products/data/models/product_model.dart';
import 'package:material_ui/material_ui.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key, required this.product});

  final ProductModel product;

  static void open(BuildContext context, ProductModel product) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ProductDetailsScreen(product: product)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 360,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ProductImagesSlider(images: product.images),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: FavouriteButton(product: product),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              product.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  '\$${product.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '\$${product.oldPrice.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: AppColors.primaryColor,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                const Spacer(),
                const Icon(Icons.star, color: AppColors.primaryColor, size: 18),
                const SizedBox(width: 4),
                Text(product.rating.toStringAsFixed(1)),
              ],
            ),
            const SizedBox(height: 16),
            Text(product.description, style: const TextStyle(height: 1.5)),
          ],
        ),
      ),
    );
  }
}
