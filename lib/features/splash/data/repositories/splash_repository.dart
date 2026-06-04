/// Splash repository.
/// Handles splash screen initialization and delay logic.
library;

import 'package:dartz/dartz.dart';
import '../../../../../core/util/app_import.dart';

/// Repository for splash screen operations.
class SplashRepository {
  SplashRepository();

  /// Initialize splash screen with a fixed delay.
  /// Returns Right(true) after delay, Left(error) on failure.
  Future<Either<String, bool>> initialize() async {
    try {
      // Fixed delay of 2.5 seconds for splash screen
      await Future.delayed(const Duration(milliseconds: 2500));

      // TODO: Add initialization logic here if needed
      // Example: Check auth state, load configuration, etc.

      return const Right(true);
    } catch (e) {
      return Left('Splash initialization failed: ${e.toString()}');
    }
  }
}
