import 'package:ecommerce_app/core/network/resulet_api.dart';
import 'package:ecommerce_app/features/products/data/models/product_model.dart';
import 'package:ecommerce_app/features/products/data/repositories/products_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'category_products_state.dart';

class CategoryProductsCubit extends Cubit<CategoryProductsState> {
  CategoryProductsCubit({required ProductsRepository repository})
    : _repository = repository,
      super(CategoryProductsInitial());

  final ProductsRepository _repository;

  Future<void> getProducts(String slug) async {
    emit(CategoryProductsLoading());

    final result = await _repository.getProductsByCategory(slug);

    if (isClosed) return;

    switch (result) {
      case SuccessApi<List<ProductModel>>():
        if (result.data.isEmpty) {
          emit(CategoryProductsEmpty());
        } else {
          emit(CategoryProductsSuccess(products: result.data));
        }
      case ErrorApi<List<ProductModel>>():
        emit(CategoryProductsError(error: result.error));
    }
  }
}
