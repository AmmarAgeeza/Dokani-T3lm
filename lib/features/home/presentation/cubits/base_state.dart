/// Base screen state for managing bottom navigation.
/// Tracks the currently selected tab and manages screen list.
library;

import '../../../../core/util/app_import.dart';

class BaseState extends Equatable {
  final int currentIndex;

  const BaseState({
    this.currentIndex = 0,
  });

  @override
  List<Object?> get props => [currentIndex];

  BaseState copyWith({int? currentIndex}) {
    return BaseState(
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }
}
