/// Home screen cubit for managing product data state.
/// Handles loading dummy product data.
library;

import '../../../../core/util/app_import.dart';
import '../../data/models/product_model.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState());

  /// Load dummy product data
  Future<void> loadProducts() async {
    emit(state.copyWith(productsStatus: RequestState.loading));

    try {
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 500));

      // Load dummy data
      final products = ProductModel.getDummyProducts();

      emit(state.copyWith(
        products: products,
        productsStatus: RequestState.success,
      ));

      log('HomeCubit: Loaded ${products.length} products');
    } catch (e) {
      log('HomeCubit: Error loading products', error: e, level: 1000);
      emit(state.copyWith(
        productsStatus: RequestState.error,
        errorMessage: 'Failed to load products',
      ));
    }
  }

  /// Remove a product from the list
  void removeProduct(String productId) {
    final updatedProducts =
        state.products.where((p) => p.id != productId).toList();
    emit(state.copyWith(products: updatedProducts));
    log('HomeCubit: Removed product $productId');
  }

  /// Get products count
  int get productsCount => state.products.length;
}
