/// Onboarding Page 1 - Discover Products.
library;

import '../../../../../core/util/app_import.dart';
import '../components/onboarding_skip_button.dart';
import '../components/onboarding_next_button.dart';
import '../components/onboarding_progress_dots.dart';

class OnboardingPage1 extends StatelessWidget {
  const OnboardingPage1({
    super.key,
    required this.onNextPressed,
    required this.onSkipPressed,
  });

  final VoidCallback onNextPressed;
  final VoidCallback onSkipPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Skip Button
            Padding(
              padding: const EdgeInsets.only(right: 24, top: 48, bottom: 16),
              child: Align(
                alignment: Alignment.topRight,
                child: OnboardingSkipButton(onPressed: onSkipPressed),
              ),
            ),

            // Main Content
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Illustration
                  Container(
                    width: 300,
                    height: 300,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.grey100,
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        AppImages.onboardingDiscover,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.search,
                            size: 120,
                            color: AppColors.primaryGreen,
                          );
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 21),

                  // Text Content
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      children: [
                        Text(
                          AppStrings.discoverProducts,
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w700,
                            fontSize: 30,
                            height: 36 / 30,
                            letterSpacing: -0.75,
                            color: const Color(0xFF111827),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          AppStrings.discoverProductsDesc,
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                            height: 26 / 16,
                            color: const Color(0xFF6B7280),
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 3,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Footer
            Padding(
              padding: const EdgeInsets.fromLTRB(32, 24, 32, 48),
              child: Column(
                children: [
                  // Progress Dots
                  Padding(
                    padding: const EdgeInsets.only(bottom: 32),
                    child: OnboardingProgressDots(
                      currentPage: 0,
                      totalPages: 3,
                    ),
                  ),

                  // Next Button
                  OnboardingNextButton(
                    text: AppStrings.next,
                    onPressed: onNextPressed,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
