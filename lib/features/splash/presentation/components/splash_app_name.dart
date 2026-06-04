/// Splash app name widget.
/// Displays the app name text.
library;

import '../../../../../core/util/app_import.dart';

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
