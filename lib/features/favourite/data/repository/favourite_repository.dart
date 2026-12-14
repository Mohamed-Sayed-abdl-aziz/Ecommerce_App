import 'package:ecommerce_app/features/favourite/data/data_sources/favourite_local_data_source.dart';
import 'package:ecommerce_app/features/products/data/models/product_model.dart';

class FavouriteRepository {
  const FavouriteRepository(this._localDataSource);

  final FavouriteLocalDataSource _localDataSource;

  List<ProductModel> getFavourites() => _localDataSource.getAll();

  bool isFavourite(int id) => _localDataSource.contains(id);

  Future<void> toggleFavourite(ProductModel product) {
    if (_localDataSource.contains(product.id)) {
      return _localDataSource.remove(product.id);
    }
    return _localDataSource.add(product);
  }
}
