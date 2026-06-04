// Basic Flutter widget test for Dokani app.

import 'package:flutter_test/flutter_test.dart';
import 'package:dokani_t3lm/app/app.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dokani_t3lm/features/splash/presentation/cubits/splash_cubit.dart';
import 'package:dokani_t3lm/features/splash/data/repositories/splash_repository.dart';

void main() {
  testWidgets('Splash screen loads correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => SplashCubit(SplashRepository()),
        child: const MyApp(),
      ),
    );

    // Verify splash screen content exists
    expect(find.text('Dokani'), findsOneWidget);
  });
}
