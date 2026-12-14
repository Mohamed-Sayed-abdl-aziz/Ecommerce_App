import 'package:ecommerce_app/features/products/data/models/product_model.dart';
import 'package:hive_ce/hive.dart';

class FavouriteLocalDataSource {
  const FavouriteLocalDataSource(this._box);

  final Box<ProductModel> _box;

  // كل المنتجات المحفوظة
  List<ProductModel> getAll() => _box.values.toList();

  // هل المنتج ده محفوظ؟
  bool contains(int id) => _box.containsKey(id);

  // الـ id هو المفتاح، فمستحيل المنتج يتكرر
  Future<void> add(ProductModel product) => _box.put(product.id, product);

  Future<void> remove(int id) => _box.delete(id);
}
