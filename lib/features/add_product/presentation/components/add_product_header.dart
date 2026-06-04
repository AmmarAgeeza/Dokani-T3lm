/// Header component for the add product screen.
/// Displays the title and subtitle.
library;

import '../../../../core/util/app_import.dart';

class AddProductHeader extends StatelessWidget {
  const AddProductHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.addNewProduct,
          style: AppTextStyles.regularBlack16,
        ),
        const SizedBox(height: 4),
        Text(
          AppStrings.fillProductDetails,
          style: AppTextStyles.regularGrey14,
        ),
      ],
    );
  }
}
