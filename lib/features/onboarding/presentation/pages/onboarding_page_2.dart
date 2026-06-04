/// Onboarding Page 2 - Fast Delivery.
library;

import '../../../../../core/util/app_import.dart';
import '../components/onboarding_skip_button.dart';
import '../components/onboarding_next_button.dart';
import '../components/onboarding_progress_dots.dart';

class OnboardingPage2 extends StatelessWidget {
  const OnboardingPage2({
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
                  // Illustration with decorative circles
                  SizedBox(
                    width: 256,
                    height: 256,
                    child: Stack(
                      children: [
                        // Background decorative circles
                        Positioned.fill(
                          child: Align(
                            alignment: Alignment.center,
                            child: Container(
                              width: 256,
                              height: 256,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: const Color(0xFFECFDF5),
                              ),
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: Align(
                            alignment: Alignment.center,
                            child: Container(
                              width: 224,
                              height: 224,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: const Color(0xFFD1FAE5).withValues(alpha: 0.5),
                              ),
                            ),
                          ),
                        ),

                        // Main icon card
                        Center(
                          child: Transform.rotate(
                            angle: -5 * 3.14159 / 180,
                            child: Container(
                              width: 128,
                              height: 128,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(24),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.1),
                                    offset: const Offset(0, 20),
                                    blurRadius: 25,
                                    spreadRadius: -5,
                                  ),
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.1),
                                    offset: const Offset(0, 8),
                                    blurRadius: 10,
                                    spreadRadius: -6,
                                  ),
                                ],
                              ),
                              child: Image.asset(
                                AppImages.onboardingFastDelivery,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(
                                    Icons.local_shipping_outlined,
                                    size: 64,
                                    color: AppColors.primaryGreen,
                                  );
                                },
                              ),
                            ),
                          ),
                        ),

                        // Small decorative icon
                        Positioned(
                          right: 0,
                          bottom: 12,
                          child: Transform.rotate(
                            angle: 10 * 3.14159 / 180,
                            child: Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                color: const Color(0xFF006B47),
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.1),
                                    offset: const Offset(0, 10),
                                    blurRadius: 15,
                                    spreadRadius: -3,
                                  ),
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.1),
                                    offset: const Offset(0, 4),
                                    blurRadius: 6,
                                    spreadRadius: -4,
                                  ),
                                ],
                              ),
                              child: Image.asset(
                                AppImages.onboardingFastDeliverySmall,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(
                                    Icons.flash_on,
                                    size: 28,
                                    color: Colors.white,
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 21),

                  // Text Content
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      children: [
                        Text(
                          AppStrings.fastDelivery,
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
                      currentPage: 1,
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
