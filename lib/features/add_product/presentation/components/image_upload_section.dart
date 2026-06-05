/// Image upload section component.
/// Handles image picking from gallery or camera and displays preview.
library;

import '../../../../core/util/app_import.dart';
import '../cubits/add_product_cubit.dart';
import '../cubits/add_product_state.dart';
import 'image_picker_dialog.dart';
import 'image_preview.dart';
import 'upload_placeholder.dart';

class ImageUploadSection extends StatelessWidget {
  const ImageUploadSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddProductCubit, AddProductState>(
      builder: (context, state) {
        return GestureDetector(
          onTap: () => _showImagePickerDialog(context),
          child: Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.grey100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.grey300, width: 2),
            ),
            child: state.selectedImage != null
                ? ImagePreview(state.selectedImage!)
                : const UploadPlaceholder(),
          ),
        );
      },
    );
  }

  void _showImagePickerDialog(BuildContext context) {
    final cubit = context.read<AddProductCubit>();
    ImagePickerDialog.show(
      context: context,
      onCameraTap: cubit.pickImageFromCamera,
      onGalleryTap: cubit.pickImageFromGallery,
    );
  }
}
