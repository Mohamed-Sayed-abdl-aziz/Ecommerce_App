import 'package:ecommerce_app/features/products/data/models/product_model.dart';
import 'package:hive_ce/hive.dart';

// سطر الربط بالملف المولد، لازم يبقى بعد الـ imports علطول
part 'hive_adapters.g.dart';

// بنطلب من المكتبة تولد adapter للموديل ده
@GenerateAdapters([AdapterSpec<ProductModel>()])
// دالة فاضية، وجودها بس عشان الـ annotation تتحط على حاجة
// ignore: unused_element
void _() {}
