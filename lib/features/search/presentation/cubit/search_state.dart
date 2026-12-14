part of 'search_cubit.dart';

@immutable
abstract class SearchState {}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchSuccess extends SearchState {
  final List<ProductModel> products;
  SearchSuccess({required this.products});
}

class SearchEmpty extends SearchState {}

class SearchError extends SearchState {
  final String error;
  SearchError({required this.error});
}
