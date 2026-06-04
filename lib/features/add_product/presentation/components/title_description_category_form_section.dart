import 'package:dokani_t3lm/features/add_product/presentation/components/category_drop_down_field.dart';

import '../../../../core/util/app_import.dart';
import 'label_field.dart';

class TitleDescriptionCategoryFormSection extends StatelessWidget {
  const TitleDescriptionCategoryFormSection({
    super.key,
    required this.titleController,
    required this.descriptionController,
    required this.selectedCategory,
    required this.onCategoryChanged,
  });
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final ProductCategory? selectedCategory;
  final ValueChanged<ProductCategory?> onCategoryChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.lightBackground,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Title
          LabelFieldComponent(
            label: AppStrings.productTitle,
            controller: titleController,
            keyboardType: TextInputType.text,
            prefixIcon: const Icon(Icons.title, size: 20),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Title is required';
              }
              return null;
            },
            hint: AppStrings.titleHint,
          ),
          const SizedBox(height: 20),
          // Description
          LabelFieldComponent(
            label: AppStrings.description,
            controller: descriptionController,
            keyboardType: TextInputType.text,
            prefixIcon: const Icon(Icons.description, size: 20),
            maxLines: 3,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Description is required';
              }
              return null;
            },
            hint: AppStrings.descriptionHint,
          ),
          const SizedBox(height: 20),
          // Category Dropdown
          CategoryDropdownField(
            selectedCategory: selectedCategory,
            onCategoryChanged: onCategoryChanged,
          ),
        ],
      ),
    );
  }
}
