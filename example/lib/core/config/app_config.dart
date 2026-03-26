// SOP Reference: 09-environment-and-flavors.md
//
// Environment configuration per flavor.
// Each flavor maps to an AppConfiguration with its own base URL.

enum AppEnvironment { development, staging, production }

class AppConfiguration {
  final String baseUrl;
  final AppEnvironment appEnvironment;

  const AppConfiguration({
    required this.baseUrl,
    required this.appEnvironment,
  });

  /// JSONPlaceholder - free fake API for demonstration
  static const staging = AppConfiguration(
    baseUrl: 'https://jsonplaceholder.typicode.com',
    appEnvironment: AppEnvironment.staging,
  );

  static const production = AppConfiguration(
    baseUrl: 'https://jsonplaceholder.typicode.com',
    appEnvironment: AppEnvironment.production,
  );
}
