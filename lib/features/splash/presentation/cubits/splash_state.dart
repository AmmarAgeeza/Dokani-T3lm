/// Splash screen state.
/// Single unified state class with status enum.
library;

import '../../../../../core/util/app_import.dart';

/// Status enum for splash screen state.
enum SplashStatus {
  initial,
  loading,
  completed,
}

/// Unified splash screen state.
class SplashState extends Equatable {
  const SplashState({
    this.status = SplashStatus.initial,
  });

  final SplashStatus status;

  @override
  List<Object?> get props => [status];

  SplashState copyWith({
    SplashStatus? status,
  }) {
    return SplashState(
      status: status ?? this.status,
    );
  }
}
