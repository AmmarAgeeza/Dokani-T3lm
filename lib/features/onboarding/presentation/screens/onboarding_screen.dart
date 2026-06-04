/// Onboarding screen with PageView.
/// Main screen for the 3-page onboarding flow.
library;

import '../../../../../core/util/app_import.dart';
import '../cubits/onboarding_cubit.dart';
import '../cubits/onboarding_state.dart';
import '../pages/onboarding_page_1.dart';
import '../pages/onboarding_page_2.dart';
import '../pages/onboarding_page_3.dart';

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

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int page) {
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<OnboardingCubit, OnboardingState>(
      listener: (context, state) {
        // Animate PageView when state currentPage changes
        if (_pageController.hasClients &&
            _pageController.page?.round() != state.currentPage) {
          _goToPage(state.currentPage);
        }
      },
      child: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          final cubit = context.read<OnboardingCubit>();

          return Scaffold(
            backgroundColor: Colors.white,
            body: PageView(
              // physics: const NeverScrollableScrollPhysics(),
              controller: _pageController,
              onPageChanged: (index) {
                cubit.goToPage(index);
              },
              children: [
                OnboardingPage1(
                  onNextPressed: cubit.nextPage,
                  onSkipPressed: cubit.skip,
                ),
                OnboardingPage2(
                  onNextPressed: cubit.nextPage,
                  onSkipPressed: cubit.skip,
                ),
                OnboardingPage3(
                  onGetStartedPressed: () => cubit.complete(context),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
