import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/network/api_constants.dart';
import 'package:ecommerce_app/features/products/data/models/category_model.dart';
import 'package:ecommerce_app/features/products/data/models/products_response_model.dart';

class ProductsApiService {
  const ProductsApiService(this._dio);

  final Dio _dio;

  Future<List<CategoryModel>> getCategories() async {
    final response = await _dio.get<List<dynamic>>(ApiConstants.categories);
    return response.data!
        .map((item) => CategoryModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<ProductsResponseModel> getProductsByCategory(
    String slug, {
    int limit = 0,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiConstants.productsByCategory(slug),
      queryParameters: {'limit': limit},
    );
    return ProductsResponseModel.fromJson(response.data!);
  }

  Future<ProductsResponseModel> searchProducts(String query) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiConstants.searchProducts,
      queryParameters: {'q': query, 'limit': 0},
    );
    return ProductsResponseModel.fromJson(response.data!);
  }
}
