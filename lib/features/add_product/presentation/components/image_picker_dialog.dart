/// Image picker dialog component.
/// Shows a bottom sheet with options to choose from gallery or camera.
library;

import '../../../../core/util/app_import.dart';

/// Returns the user's choice: 'gallery', 'camera', or null (cancelled)
Future<String?> showImagePickerDialog(BuildContext context) {
  return showModalBottomSheet<String>(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (context) => const _ImagePickerDialogContent(),
  );
}

class _ImagePickerDialogContent extends StatelessWidget {
  const _ImagePickerDialogContent();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.grey300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            _buildOption(
              context,
              icon: Icons.photo_library_rounded,
              label: AppStrings.chooseFromGallery,
              value: 'gallery',
            ),
            const Divider(height: 1, color: AppColors.grey200),
            _buildOption(
              context,
              icon: Icons.camera_alt_rounded,
              label: AppStrings.takePhoto,
              value: 'camera',
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return InkWell(
      onTap: () => Navigator.of(context).pop(value),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Row(
          children: [
            Icon(
              icon,
              color: AppColors.primaryGreen,
              size: 24,
            ),
            const SizedBox(width: 16),
            Text(
              label,
              style: AppTextStyles.regularBlack16,
            ),
          ],
        ),
      ),
    );
  }
}
