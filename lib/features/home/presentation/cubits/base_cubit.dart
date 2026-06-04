/// Base screen cubit for managing bottom navigation state.
/// Handles tab switching between Home, Add, and Profile screens.
library;

import '../../../../core/util/app_import.dart';
import 'base_state.dart';

class BaseCubit extends Cubit<BaseState> {
  BaseCubit() : super(const BaseState());

  /// Change the current tab index
  void changeTab(int index) {
    emit(state.copyWith(currentIndex: index));
  }

  /// Get the current tab index
  int get currentIndex => state.currentIndex;
}
