import 'package:ecommerce_app/core/network/dio_client.dart';
import 'package:ecommerce_app/core/utils/app_colors.dart';
import 'package:ecommerce_app/features/favourite/data/data_sources/favourite_local_data_source.dart';
import 'package:ecommerce_app/features/favourite/data/hive/hive_adapters.dart';
import 'package:ecommerce_app/features/favourite/data/repository/favourite_repository.dart';
import 'package:ecommerce_app/features/favourite/presentation/cubit/favourite_cubit.dart';
import 'package:ecommerce_app/features/main_layout/presentation/screens/main_screen.dart';
import 'package:ecommerce_app/features/products/data/data_sources/products_api_service.dart';
import 'package:ecommerce_app/features/products/data/models/product_model.dart';
import 'package:ecommerce_app/features/products/data/repositories/products_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(ProductModelAdapter());
  final box = await Hive.openBox<ProductModel>('favourites');

  final favouriteRepository = FavouriteRepository(
    FavouriteLocalDataSource(box),
  );

  runApp(
    RepositoryProvider(
      create: (_) => ProductsRepository(ProductsApiService(DioClient.instance)),
      child: BlocProvider(
        create: (_) =>
            FavouriteCubit(repository: favouriteRepository)..loadFavourites(),
        child: const EcommerceApp(),
      ),
    ),
  );
}

class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fashion Store',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryColor,
          primary: AppColors.primaryColor,
        ),
        scaffoldBackgroundColor: AppColors.backgroundColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.backgroundColor,
          centerTitle: true,
          scrolledUnderElevation: 0,
        ),
      ),
      home: const MainScreen(),
    );
  }
}
