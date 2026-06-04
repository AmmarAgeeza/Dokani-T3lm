/// Main application widget.
/// MyApp configuration lives here, NOT in main.dart.
library;

import '../core/navigation/app_router.dart';
import '../core/navigation/routes.dart';
import '../core/util/app_import.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      // TODO: Uncomment when dark theme is needed
      // darkTheme: AppTheme.darkTheme,
      // themeMode: ThemeMode.system,
      onGenerateRoute: AppRouter.onGenerateRoute,
      initialRoute: Routes.splash,
    );
  }
}
