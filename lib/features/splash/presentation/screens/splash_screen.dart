/// Splash screen.
/// First screen shown when app launches.
library;

import '../../../../../core/navigation/routes.dart';
import '../../../../../core/util/app_import.dart';
import '../components/splash_content.dart' show SplashContent;

/// Splash screen widget.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToOnboarding();
  }

  /// Navigate to onboarding after a 3-second delay.
  Future<void> _navigateToOnboarding() async {
    await Future.delayed(const Duration(seconds: 3));

    if (mounted) {
      Navigator.pushReplacementNamed(context, Routes.onboarding);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SplashContent());
  }
}
