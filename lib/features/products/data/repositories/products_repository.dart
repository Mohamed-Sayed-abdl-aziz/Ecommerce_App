import 'package:ecommerce_app/core/handler/handler_api_dio.dart';
import 'package:ecommerce_app/core/network/resulet_api.dart';
import 'package:ecommerce_app/core/utils/clothing_categories.dart';
import 'package:ecommerce_app/features/products/data/data_sources/products_api_service.dart';
import 'package:ecommerce_app/features/products/data/models/category_model.dart';
import 'package:ecommerce_app/features/products/data/models/product_model.dart';

class ProductsRepository {
  const ProductsRepository(this._apiService);

  final ProductsApiService _apiService;

  Future<ResultApi<List<CategoryModel>>> getCategories() {
    return ApiHandlerDioE.execute(() async {
      final categories = await _apiService.getCategories();
      return categories
          .where((c) => ClothingCategories.slugs.contains(c.slug))
          .toList();
    });
  }

  Future<ResultApi<List<ProductModel>>> getHomeProducts() {
    return ApiHandlerDioE.execute(() async {
      final responses = await Future.wait(
        ClothingCategories.slugs.map(
          (slug) => _apiService.getProductsByCategory(slug, limit: 4),
        ),
      );
      return responses.expand((r) => r.products).toList();
    });
  }

  Future<ResultApi<List<ProductModel>>> getProductsByCategory(String slug) {
    return ApiHandlerDioE.execute(() async {
      final response = await _apiService.getProductsByCategory(slug);
      return response.products;
    });
  }

  Future<ResultApi<List<ProductModel>>> searchProducts(String query) {
    return ApiHandlerDioE.execute(() async {
      final response = await _apiService.searchProducts(query);
      final text = query.toLowerCase();
      return response.products
          .where(
            (p) =>
                ClothingCategories.slugs.contains(p.category) &&
                p.title.toLowerCase().contains(text),
          )
          .toList();
    });
  }
}
