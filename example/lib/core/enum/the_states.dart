// SOP Reference: 03-state-management.md
//
// Every API-driven state must use TheStates to track its lifecycle.

enum TheStates {
  initial,
  loading,
  success,
  error,
  loadingMore;

  bool get isInitial => this == TheStates.initial;
  bool get isLoading => this == TheStates.loading;
  bool get isSuccess => this == TheStates.success;
  bool get isError => this == TheStates.error;
  bool get isLoadingMore => this == TheStates.loadingMore;
}
