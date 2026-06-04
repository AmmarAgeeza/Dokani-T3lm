import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/services/service_locator.dart';
import 'core/bloc/bloc_observer.dart';
import 'app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Setup service locator
  await setupServiceLocator();

  // Set BlocObserver
  Bloc.observer = sl<AppBlocObserver>();

  runApp(
    const MyApp(),
  );
}
