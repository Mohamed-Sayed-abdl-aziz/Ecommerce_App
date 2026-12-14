part of 'home_cubit.dart';

@immutable
abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeSuccess extends HomeState {
  final List<CategoryModel> categories;
  final List<ProductModel> products;
  HomeSuccess({required this.categories, required this.products});
}

class HomeEmpty extends HomeState {}

class HomeError extends HomeState {
  final String error;
  HomeError({required this.error});
}
