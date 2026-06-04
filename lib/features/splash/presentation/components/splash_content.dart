/// Splash content component.
/// Displays the logo and app name centered on screen.
library;

import '../../../../../core/util/app_import.dart';
import 'splash_logo.dart';
import 'splash_app_name.dart';

/// Splash screen content widget.
class SplashContent extends StatelessWidget {
  const SplashContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(color: AppColors.primaryGreen),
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
