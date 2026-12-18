import 'package:ecommerce_app/features/products/data/models/product_model.dart';
import 'package:hive_ce/hive.dart';

part 'hive_adapters.g.dart';

@GenerateAdapters([AdapterSpec<ProductModel>()])
// ignore: unused_element
void _() {}
