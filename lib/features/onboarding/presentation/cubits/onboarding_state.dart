/// Onboarding screen state.
/// Single unified state class with current page index.
library;

import '../../../../../core/util/app_import.dart';

/// Status enum for onboarding state.
enum OnboardingStatus {
  initial,
  completed,
}

/// Unified onboarding state.
class OnboardingState extends Equatable {
  const OnboardingState({
    this.currentPage = 0,
    this.status = OnboardingStatus.initial,
  });

  final int currentPage;
  final OnboardingStatus status;

  @override
  List<Object?> get props => [currentPage, status];

  OnboardingState copyWith({
    int? currentPage,
    OnboardingStatus? status,
  }) {
    return OnboardingState(
      currentPage: currentPage ?? this.currentPage,
      status: status ?? this.status,
    );
  }
}
