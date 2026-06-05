/// Image picker dialog component.
/// Shows options to pick image from camera or gallery.
library;

import '../../../../core/util/app_import.dart';

class ImagePickerDialog extends StatelessWidget {
  final VoidCallback onCameraTap;
  final VoidCallback onGalleryTap;

  const ImagePickerDialog({
    super.key,
    required this.onCameraTap,
    required this.onGalleryTap,
  });

  static Future<void> show({
    required BuildContext context,
    required VoidCallback onCameraTap,
    required VoidCallback onGalleryTap,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => ImagePickerDialog(
        onCameraTap: onCameraTap,
        onGalleryTap: onGalleryTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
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
          const SizedBox(height: 16),
          Text(
            AppStrings.selectImageSource,
            style: AppTextStyles.semiBoldBlack16,
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _PickerOption(
                  icon: Icons.camera_alt,
                  label: AppStrings.camera,
                  onTap: () {
                    Navigator.pop(context);
                    onCameraTap();
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _PickerOption(
                  icon: Icons.photo_library,
                  label: AppStrings.gallery,
                  onTap: () {
                    Navigator.pop(context);
                    onGalleryTap();
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _PickerOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _PickerOption({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.grey100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, size: 32, color: AppColors.primaryGreen),
            const SizedBox(height: 8),
            Text(label, style: AppTextStyles.mediumGrey14),
          ],
        ),
      ),
    );
  }
}
