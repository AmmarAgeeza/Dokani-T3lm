/// Upload placeholder component.
/// Shows the upload UI when no image is selected.
library;

import '../../../../core/util/app_import.dart';

class UploadPlaceholder extends StatelessWidget {
  const UploadPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: AppColors.primaryGreen,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.add, color: AppColors.white, size: 24),
        ),
        const SizedBox(height: 12),
        Text(AppStrings.uploadProductImage, style: AppTextStyles.mediumBlack14),
        const SizedBox(height: 4),
        Text(AppStrings.dragAndDropOrBrowse, style: AppTextStyles.mediumGrey12),
      ],
    );
  }
}
