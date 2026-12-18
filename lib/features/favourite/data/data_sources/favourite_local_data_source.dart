import 'package:ecommerce_app/features/products/data/models/product_model.dart';
import 'package:hive_ce/hive.dart';

class FavouriteLocalDataSource {
  const FavouriteLocalDataSource(this._box);

  final Box<ProductModel> _box;

  List<ProductModel> getAll() => _box.values.toList();

  bool contains(int id) => _box.containsKey(id);

  Future<void> add(ProductModel product) => _box.put(product.id, product);

  Future<void> remove(int id) => _box.delete(id);
}
