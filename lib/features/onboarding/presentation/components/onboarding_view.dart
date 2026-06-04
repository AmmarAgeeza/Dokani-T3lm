/// Onboarding view with PageView builder.
/// Main view for the onboarding flow.
library;

import '../../../../core/util/app_import.dart';
import '../cubits/onboarding_cubit.dart';
import '../cubits/onboarding_state.dart';
import '../../data/models/onboarding_model.dart';
import 'onboarding_page.dart';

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
          final pages = OnboardingModel.pages;
          final totalPages = pages.length;

          return Scaffold(
            backgroundColor: Colors.white,
            body: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                cubit.goToPage(index);
              },
              itemCount: totalPages,
              itemBuilder: (context, index) {
                final isLastPage = index == totalPages - 1;
                return OnboardingPage(
                  data: pages[index],
                  currentPage: index,
                  totalPages: totalPages,
                  onNextPressed: cubit.nextPage,
                  onSkipPressed: isLastPage ? null : cubit.skip,
                  onGetStartedPressed: isLastPage
                      ? () => cubit.complete(context)
                      : null,
                );
              },
            ),
          );
        },
      ),
    );
  }
}
