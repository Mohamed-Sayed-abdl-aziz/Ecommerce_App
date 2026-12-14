import 'dart:async';

import 'package:ecommerce_app/core/network/resulet_api.dart';
import 'package:ecommerce_app/features/products/data/models/product_model.dart';
import 'package:ecommerce_app/features/products/data/repositories/products_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit({required ProductsRepository repository})
    : _repository = repository,
      super(SearchInitial());

  final ProductsRepository _repository;
  Timer? _debounce;
  String _query = '';

  void onQueryChanged(String text) {
    final query = text.trim();
    if (query == _query) return;
    _query = query;

    _debounce?.cancel();

    if (query.isEmpty) {
      emit(SearchInitial());
      return;
    }

    _debounce = Timer(const Duration(milliseconds: 500), () => _search(query));
  }

  void retry() => _search(_query);

  Future<void> _search(String query) async {
    emit(SearchLoading());

    final result = await _repository.searchProducts(query);

    if (isClosed || query != _query) return;

    switch (result) {
      case SuccessApi<List<ProductModel>>():
        if (result.data.isEmpty) {
          emit(SearchEmpty());
        } else {
          emit(SearchSuccess(products: result.data));
        }
      case ErrorApi<List<ProductModel>>():
        emit(SearchError(error: result.error));
    }
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
