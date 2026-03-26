// SOP Reference: 10-error-handling.md
//
// Error hierarchy for the application.
// Remote sources throw these; repositories catch and wrap in Either.

abstract class AppError {
  final String message;
  const AppError(this.message);

  @override
  String toString() => message;
}

// Server returned an error (4xx, 5xx) with a message
class ApiErrorResponse extends AppError {
  final int? statusCode;

  const ApiErrorResponse({
    required String message,
    this.statusCode,
  }) : super(message);
}

// Unexpected error within the app (parsing failure, null response)
class InternalAppError extends AppError {
  const InternalAppError([super.message = 'Something went wrong']);
}

// Network unreachable, socket exception
class ApiConnectionError extends AppError {
  const ApiConnectionError([super.message = 'No internet connection']);
}

// Request timed out
class ApiTimeoutError extends AppError {
  const ApiTimeoutError([super.message = 'Server not responding']);
}
