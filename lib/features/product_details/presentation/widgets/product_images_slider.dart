import 'package:ecommerce_app/core/utils/app_colors.dart';
import 'package:ecommerce_app/core/widgets/cach_networking_image.dart';
import 'package:material_ui/material_ui.dart';

class ProductImagesSlider extends StatefulWidget {
  const ProductImagesSlider({super.key, required this.images});

  final List<String> images;

  @override
  State<ProductImagesSlider> createState() => _ProductImagesSliderState();
}

class _ProductImagesSliderState extends State<ProductImagesSlider> {
  // رقم الصورة الظاهرة دلوقتي
  int _currentImage = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // PageView: كل صورة في صفحة، وبتقلب بالسحب
        Expanded(
          child: PageView.builder(
            itemCount: widget.images.length,
            onPageChanged: (index) => setState(() => _currentImage = index),
            itemBuilder: (context, index) => CacheNetworkImage(
              imageUrl: widget.images[index],
              width: double.infinity,
              fit: BoxFit.contain,
            ),
          ),
        ),
        // النقط بتظهر بس لو فيه أكتر من صورة
        if (widget.images.length > 1)
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              // List.generate: بتعمل نقطة لكل صورة
              children: List.generate(
                widget.images.length,
                (index) => Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    // النقطة الحالية غامقة والباقي رمادي
                    color: index == _currentImage
                        ? AppColors.secondaryColor
                        : Colors.grey.shade400,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
