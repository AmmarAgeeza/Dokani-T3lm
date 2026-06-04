/// Home screen state for managing product data.
/// Tracks products, loading state, and error messages.
library;

import '../../../../core/util/app_import.dart';
import '../../data/models/product_model.dart';

class HomeState extends Equatable {
  final List<ProductModel> products;
  final RequestState productsStatus;
  final String? errorMessage;

  const HomeState({
    this.products = const [],
    this.productsStatus = RequestState.initial,
    this.errorMessage,
  });

  @override
  List<Object?> get props => [products, productsStatus, errorMessage];

  HomeState copyWith({
    List<ProductModel>? products,
    RequestState? productsStatus,
    String? errorMessage,
  }) {
    return HomeState(
      products: products ?? this.products,
      productsStatus: productsStatus ?? this.productsStatus,
      errorMessage: errorMessage,
    );
  }
}
