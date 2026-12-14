import 'package:ecommerce_app/features/favourite/data/repository/favourite_repository.dart';
import 'package:ecommerce_app/features/products/data/models/product_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'favourite_state.dart';

class FavouriteCubit extends Cubit<FavouriteState> {
  FavouriteCubit({required FavouriteRepository repository})
    : _repository = repository,
      super(FavouriteInitial());

  final FavouriteRepository _repository;

  void loadFavourites() {
    final products = _repository.getFavourites();
    if (products.isEmpty) {
      emit(FavouriteEmpty());
    } else {
      emit(FavouriteSuccess(products: products));
    }
  }

  bool isFavourite(int id) => _repository.isFavourite(id);

  Future<void> toggleFavourite(ProductModel product) async {
    try {
      await _repository.toggleFavourite(product);
    } catch (_) {
      emit(FavouriteError(error: 'Could not update favourites'));
    }
    // في الحالتين رجّع القائمة الحالية للشاشة
    loadFavourites();
  }
}
