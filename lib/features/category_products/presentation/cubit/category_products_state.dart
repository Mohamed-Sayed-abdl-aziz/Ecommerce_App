part of 'category_products_cubit.dart';

@immutable
abstract class CategoryProductsState {}

class CategoryProductsInitial extends CategoryProductsState {}

class CategoryProductsLoading extends CategoryProductsState {}

class CategoryProductsSuccess extends CategoryProductsState {
  final List<ProductModel> products;
  CategoryProductsSuccess({required this.products});
}

class CategoryProductsEmpty extends CategoryProductsState {}

class CategoryProductsError extends CategoryProductsState {
  final String error;
  CategoryProductsError({required this.error});
}
