import '../../../../core/util/app_import.dart';
import 'label_field.dart';

class PriceDiscountRateStockSection extends StatelessWidget {
  const PriceDiscountRateStockSection({
    super.key,
    required this.priceController,
    required this.discountController,
    required this.ratingController,
    required this.stockController,
  });
  final TextEditingController priceController;
  final TextEditingController discountController;
  final TextEditingController ratingController;
  final TextEditingController stockController;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(21, 21, 21, 0),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 1,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        childAspectRatio: 1.45,
        children: [
          // Price
          LabelFieldComponent(
            label: AppStrings.price,
            hint: '0.00',
            controller: priceController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            prefixIcon: const Icon(Icons.attach_money, size: 20),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Price is required';
              }
              final price = double.tryParse(value);
              if (price == null || price < 0) {
                return 'Enter a valid price';
              }
              return null;
            },
          ),
          // Discount
          LabelFieldComponent(
            label: AppStrings.discount,
            hint: '0',
            controller: discountController,
            keyboardType: TextInputType.number,
            prefixIcon: const Icon(Icons.percent, size: 16),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Discount is required';
              }
              final discount = int.tryParse(value);
              if (discount == null || discount < 0 || discount > 100) {
                return 'Enter 0-100';
              }
              return null;
            },
          ),
          // Rating
          LabelFieldComponent(
            label: AppStrings.initialRating,
            hint: '5.0',
            controller: ratingController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            prefixIcon: const Icon(Icons.star_border, size: 20),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Rating is required';
              }
              final rating = double.tryParse(value);
              if (rating == null || rating < 0 || rating > 5) {
                return 'Enter 0-5';
              }
              return null;
            },
          ),
          // Stock Count
          LabelFieldComponent(
            label: AppStrings.stockCount,
            hint: '0',
            controller: stockController,
            keyboardType: TextInputType.number,
            prefixIcon: const Icon(Icons.inventory_2_outlined, size: 20),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Stock is required';
              }
              final stock = int.tryParse(value);
              if (stock == null || stock < 0) {
                return 'Enter a valid number';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }
}
