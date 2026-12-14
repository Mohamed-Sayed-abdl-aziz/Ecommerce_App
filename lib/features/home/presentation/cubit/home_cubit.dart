import 'package:ecommerce_app/core/network/resulet_api.dart';
import 'package:ecommerce_app/features/products/data/models/category_model.dart';
import 'package:ecommerce_app/features/products/data/models/product_model.dart';
import 'package:ecommerce_app/features/products/data/repositories/products_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required ProductsRepository repository})
    : _repository = repository,
      super(HomeInitial());

  final ProductsRepository _repository;

  Future<void> getHomeData() async {
    emit(HomeLoading());

    // بنبدأ الطلبين الأول، وبعدين نستناهم
    final categoriesFuture = _repository.getCategories();
    final productsFuture = _repository.getHomeProducts();
    final categoriesResult = await categoriesFuture;
    final productsResult = await productsFuture;

    switch (categoriesResult) {
      case ErrorApi<List<CategoryModel>>():
        emit(HomeError(error: categoriesResult.error));
      case SuccessApi<List<CategoryModel>>():
        switch (productsResult) {
          case ErrorApi<List<ProductModel>>():
            emit(HomeError(error: productsResult.error));
          case SuccessApi<List<ProductModel>>():
            if (productsResult.data.isEmpty) {
              emit(HomeEmpty());
            } else {
              emit(
                HomeSuccess(
                  categories: categoriesResult.data,
                  products: productsResult.data,
                ),
              );
            }
        }
    }
  }
}
