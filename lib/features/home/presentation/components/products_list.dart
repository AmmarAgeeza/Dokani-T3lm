
import 'package:dokani_t3lm/core/util/app_import.dart';

import '../cubits/home_cubit.dart';
import '../cubits/home_state.dart';
import 'product_card.dart';

class ProductsList extends StatelessWidget {
  const ProductsList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocBuilder<HomeCubit, HomeState>(
        buildWhen: (previous, current) =>
            previous.productsStatus != current.productsStatus ||
            previous.products != current.products,
        builder: (context, state) {
          if (state.productsStatus == RequestState.loading) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryGreen,
              ),
            );
          }
    
          if (state.productsStatus == RequestState.error) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 48,
                    color: AppColors.textError,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    state.errorMessage ?? 'An error occurred',
                    style: AppTextStyles.mediumError14,
                  ),
                  const SizedBox(height: 16),
                  AppTextButton(
                    text: 'Retry',
                    onPressed: () {
                      context.read<HomeCubit>().loadProducts();
                    },
                  ),
                ],
              ),
            );
          }
    
          if (state.products.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.inventory_2_outlined,
                    size: 48,
                    color: AppColors.grey400,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No products found',
                    style: AppTextStyles.mediumGrey14,
                  ),
                ],
              ),
            );
          }
    
          // Products List (single column)
          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            // Add bottom padding for content to be visible above nav bar
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: state.products.length,
            itemBuilder: (context, index) {
              final product = state.products[index];
              return Padding(
                padding: EdgeInsets.only(
                  bottom: index == state.products.length - 1 ? 100 : 24,
                ),
                child: ProductCard(
                  product: product,
                  onRemove: () {
                    context.read<HomeCubit>().removeProduct(product.id);
                  },
                  onTap: () {
                    log(
                      'Product tapped: ${product.title}',
                      name: 'HomeScreen',
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
