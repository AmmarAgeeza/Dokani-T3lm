/// Centralized enum definitions for the application.
/// All enums used by State classes must be defined here.
/// NEVER define enums inside Cubit or State files.
library;

/// Status enum for tracking request states across the app.
enum RequestState {
  initial,
  loading,
  success,
  error,
  empty,
}

/// Status enum for bottom navigation state.
enum BottomState {
  home,
  search,
  profile,
  settings,
}

// TODO: Add more enums as needed
// enum AuthState {
//   initial,
//   authenticated,
//   unauthenticated,
// }
