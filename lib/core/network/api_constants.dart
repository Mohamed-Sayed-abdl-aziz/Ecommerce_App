abstract class ApiConstants {
  static const String baseUrl = 'https://dummyjson.com';

  static const String categories = '/products/categories';
  static const String products = '/products';
  static const String searchProducts = '/products/search';

  static String productsByCategory(String slug) => '/products/category/$slug';
}
