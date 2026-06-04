/// Image upload section component.
/// Handles image picking from gallery or camera and displays preview.
library;

import 'dart:io';

import 'package:image_picker/image_picker.dart';

import '../../../../core/util/app_import.dart';
import '../cubits/add_product_cubit.dart';
import '../cubits/add_product_state.dart';
import 'image_picker_dialog.dart';

class ImageUploadSection extends StatelessWidget {
  const ImageUploadSection({super.key});

  Future<void> _pickImage(BuildContext context, ImageSource source) async {}

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddProductCubit, AddProductState>(
      buildWhen: (previous, current) =>
          previous.selectedImage != current.selectedImage,
      builder: (context, state) {
        final hasImage = state.selectedImage != null;

        return GestureDetector(
          onTap: () => _showPickerOptions(context),
          child: Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.grey100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.grey300, width: 2),
            ),
            child: hasImage
                ? _buildImagePreview(context, state.selectedImage!)
                : _buildUploadPlaceholder(),
          ),
        );
      },
    );
  }

  Widget _buildUploadPlaceholder() {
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

  Widget _buildImagePreview(BuildContext context, XFile image) {
    return Stack(
      children: [
        Positioned.fill(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(File(image.path), fit: BoxFit.cover),
          ),
        ),
        Positioned(
          top: 8,
          right: 8,
          child: GestureDetector(
            onTap: () {},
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
          ),
        ),
      ],
    );
  }

  Future<void> _showPickerOptions(BuildContext context) async {
    final choice = await showImagePickerDialog(context);
    if (choice == null || !context.mounted) return;

    ImageSource source = choice == 'camera'
        ? ImageSource.camera
        : ImageSource.gallery;

    _pickImage(context, source);
  }
}
