/// Auth header widget with back button and optional icon.
/// Standard header for authentication screens.
library;

import '../../../core/util/app_import.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({
    super.key,
    this.title,
    this.subtitle,
    this.showBackButton = true,
    this.showIcon = false,
    this.iconSize = 48,
    this.onBackPressed,
  });

  final String? title;
  final String? subtitle;
  final bool showBackButton;
  final bool showIcon;
  final double iconSize;
  final VoidCallback? onBackPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (showBackButton)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: GestureDetector(
                onTap: onBackPressed ?? () => Navigator.pop(context),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: AppColors.lightBackground,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new,
                    size: 16,
                    color: AppColors.textBlack,
                  ),
                ),
              ),
            ),
          ),
        if (showIcon)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Center(
              child: Container(
                width: iconSize,
                height: iconSize,
                decoration: BoxDecoration(
                  color: AppColors.textPrimary.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.lock_outline,
                  size: iconSize * 0.42,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ),
        if (title != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              title!,
              style: AppTextStyles.semiBoldBlack28,
              textAlign: TextAlign.center,
            ),
          ),
        if (subtitle != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 32),
            child: Text(
              subtitle!,
              style: AppTextStyles.regularGrey16,
              textAlign: TextAlign.center,
            ),
          ),
      ],
    );
  }
}
