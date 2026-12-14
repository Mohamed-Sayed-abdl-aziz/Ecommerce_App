part of 'favourite_cubit.dart';

@immutable
abstract class FavouriteState {}

class FavouriteInitial extends FavouriteState {}

class FavouriteSuccess extends FavouriteState {
  final List<ProductModel> products;
  FavouriteSuccess({required this.products});
}

class FavouriteEmpty extends FavouriteState {}

class FavouriteError extends FavouriteState {
  final String error;
  FavouriteError({required this.error});
}
