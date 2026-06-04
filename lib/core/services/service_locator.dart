/// Service locator setup using get_it.
/// All dependency injection is managed here.
/// NEVER instantiate Cubits or Repositories manually.
library;

import '../../../core/util/app_import.dart';
import '../../features/home/presentation/cubits/base_cubit.dart';
import '../../features/home/presentation/cubits/home_cubit.dart';

// Service locator instance
final sl = GetIt.instance;

/// Setup all service locator dependencies.
/// Call this in main() before runApp().
Future<void> setupServiceLocator() async {
  // Ensure all instances are reset (useful for testing)
  // await sl.reset();

  // Register BlocObserver as a singleton
  sl.registerLazySingleton<AppBlocObserver>(() => AppBlocObserver());

  // Register Home Screen Cubits
  sl.registerLazySingleton<BaseCubit>(() => BaseCubit());
  sl.registerFactory<HomeCubit>(() => HomeCubit());

  // TODO: Register more repositories and cubits as needed
  // Example:
  // sl.registerLazySingleton<AuthRepository>(() => AuthRepository());
  // sl.registerFactory(() => AuthCubit(sl()));
}
