/// Splash screen cubit.
/// Manages splash screen state and navigation.
library;

import '../../../../../core/util/app_import.dart';
import '../../data/repositories/splash_repository.dart';
import 'splash_state.dart';

/// Cubit for managing splash screen state.
class SplashCubit extends Cubit<SplashState> {
  SplashCubit(this._repository) : super(const SplashState());

  final SplashRepository _repository;

  /// Initialize splash screen.
  /// Call this when the splash screen is first displayed.
  Future<void> initialize() async {
    emit(state.copyWith(status: SplashStatus.loading));

    final result = await _repository.initialize();

    result.fold(
      (error) {
        log('Splash initialization error: $error', level: 1000);
        // Even on error, emit completed to allow navigation
        emit(state.copyWith(status: SplashStatus.completed));
      },
      (_) {
        emit(state.copyWith(status: SplashStatus.completed));
      },
    );
  }
}
