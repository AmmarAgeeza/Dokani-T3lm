/// Onboarding cubit.
/// Manages onboarding page navigation and state.
library;

import '../../../../../core/navigation/routes.dart';
import '../../../../../core/util/app_import.dart';
import 'onboarding_state.dart';

/// Cubit for managing onboarding state.
class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(const OnboardingState());

  static const int totalPages = 3;

  /// Move to the next page.
  void nextPage() {
    if (state.currentPage < totalPages - 1) {
      emit(state.copyWith(currentPage: state.currentPage + 1));
    }
  }

  /// Skip to the last page.
  void skip() {
    emit(state.copyWith(currentPage: totalPages - 1));
  }

  /// Navigate to specific page.
  void goToPage(int page) {
    if (page >= 0 && page < totalPages) {
      emit(state.copyWith(currentPage: page));
    }
  }

  /// Mark onboarding as completed and navigate to login.
  void complete(BuildContext context) {
    emit(state.copyWith(
      currentPage: totalPages - 1,
      status: OnboardingStatus.completed,
    ));

    // Navigate to login screen
    Navigator.pushReplacementNamed(context, Routes.login);
  }
}
