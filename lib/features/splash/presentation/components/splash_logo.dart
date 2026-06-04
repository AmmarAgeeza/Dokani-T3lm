/// Splash logo widget.
/// Displays the app logo with a fallback icon.
library;

import '../../../../../core/util/app_import.dart';

/// Splash logo widget.
class SplashLogo extends StatelessWidget {
  const SplashLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0),
        borderRadius: BorderRadius.circular(0),
      ),
      child: Image.asset(
        AppImages.dokaniLogo,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          // Fallback if image not found
          return Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.shopping_bag,
              size: 80,
              color: AppColors.white,
            ),
          );
        },
      ),
    );
  }
}
