/// Remove button component.
/// Circular button with X icon to remove the selected image.
library;

import '../../../../core/util/app_import.dart';
import '../cubits/add_product_cubit.dart';

class RemoveButton extends StatelessWidget {
  const RemoveButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.read<AddProductCubit>().removeImage(),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: AppColors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: const Icon(
          Icons.close,
          color: AppColors.textBlack,
          size: 20,
        ),
      ),
    );
  }
}
