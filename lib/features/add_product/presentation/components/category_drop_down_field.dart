
import 'package:dokani_t3lm/core/util/app_import.dart';

class CategoryDropdownField extends StatelessWidget {
  const CategoryDropdownField({
    super.key,
    required this.selectedCategory,
    required this.onCategoryChanged,
  });

  final ProductCategory? selectedCategory;
  final ValueChanged<ProductCategory?> onCategoryChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.category, style: AppTextStyles.mediumBlack14),
        const SizedBox(height: 6),
        AppDropdownFormField<ProductCategory>(
          initialValue: selectedCategory,
          hint: AppStrings.selectCategory,
          prefixIcon: const Icon(Icons.category_outlined, size: 20),
          items: ProductCategory.values
              .map(
                (category) => DropdownMenuItem<ProductCategory>(
                  value: category,
                  child: Text(category.displayName),
                ),
              )
              .toList(),
          onChanged: onCategoryChanged,
          validator: (value) {
            if (value == null) {
              return 'Please select a category';
            }
            return null;
          },
        ),
      ],
    );
  }
}
