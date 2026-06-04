/// Splash screen.
/// First screen shown when app launches.
library;

import 'package:flutter_bloc/flutter_bloc.dart' show BlocListener;
import '../../../../../core/navigation/routes.dart';
import '../../../../../core/util/app_import.dart';
import '../cubits/splash_cubit.dart';
import '../cubits/splash_state.dart';
import '../components/splash_content.dart'
    show SplashContent;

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
    // Start initialization when screen is first displayed
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SplashCubit>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, SplashState>(
      listener: (context, state) {
        // Navigate to onboarding when splash is completed
        if (state.status == SplashStatus.completed) {
          Navigator.pushReplacementNamed(context, Routes.onboarding);
        }
      },
      child: const Scaffold(
        body: SplashContent(),
      ),
    );
  }
}
