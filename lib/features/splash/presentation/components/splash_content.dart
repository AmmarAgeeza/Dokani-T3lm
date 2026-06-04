/// Splash content component.
/// Displays the logo and app name centered on screen.
library;

import '../../../../../core/util/app_import.dart';

/// Splash screen content widget.
class SplashContent extends StatelessWidget {
  const SplashContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [AppColors.primaryGreen, AppColors.primaryGreen],
        ),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Logo
          SplashLogo(),
          SizedBox(height: 24),
          // App Name
          SplashAppName(),
        ],
      ),
    );
  }
}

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

/// Splash app name widget.
class SplashAppName extends StatelessWidget {
  const SplashAppName({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      AppStrings.appName,
      style: AppTextStyles.boldWhite57,
      textAlign: TextAlign.center,
    );
  }
}
