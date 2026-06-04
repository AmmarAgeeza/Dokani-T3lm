/// Service locator setup using get_it.
/// All dependency injection is managed here.
/// NEVER instantiate Cubits or Repositories manually.
library;

import '../../../core/util/app_import.dart';

// Service locator instance
final sl = GetIt.instance;

/// Setup all service locator dependencies.
/// Call this in main() before runApp().
Future<void> setupServiceLocator() async {
  // Ensure all instances are reset (useful for testing)
  // await sl.reset();

  // Register BlocObserver as a singleton
  sl.registerLazySingleton<AppBlocObserver>(() => AppBlocObserver());

  // TODO: Register more repositories and cubits as needed
  // Example:
  // sl.registerLazySingleton<AuthRepository>(() => AuthRepository());
  // sl.registerFactory(() => AuthCubit(sl()));
}
