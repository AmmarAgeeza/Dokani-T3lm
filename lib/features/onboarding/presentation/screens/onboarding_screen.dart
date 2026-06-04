/// Onboarding screen with PageView.
/// Main screen for the onboarding flow.
library;

import '../../../../../core/util/app_import.dart';
import '../cubits/onboarding_cubit.dart';
import '../components/onboarding_view.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingCubit(),
      child: const OnboardingView(),
    );
  }
}
