/// App-wide BlocObserver for logging state changes.
/// All Cubit state changes are logged through this observer.
library;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:developer' show log;

class AppBlocObserver extends BlocObserver {
  @override
  void onCreate(BlocBase bloc) {
    super.onCreate(bloc);
    log('Bloc Created: ${bloc.runtimeType}', name: 'BlocObserver');
  }

  @override
  void onEvent(Bloc bloc, Object? event) {
    super.onEvent(bloc, event);
    log('Event: ${bloc.runtimeType} - $event', name: 'BlocObserver');
  }

  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
    log(
      'State Change: ${bloc.runtimeType}\n'
      '  Current: ${change.currentState}\n'
      '  Next: ${change.nextState}',
      name: 'BlocObserver',
    );
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);
    log(
      'Error: ${bloc.runtimeType}\n'
      '  Error: $error\n'
      '  StackTrace: $stackTrace',
      level: 1000, // severe
      name: 'BlocObserver',
    );
  }

  @override
  void onClose(BlocBase bloc) {
    super.onClose(bloc);
    log('Bloc Closed: ${bloc.runtimeType}', name: 'BlocObserver');
  }
}
