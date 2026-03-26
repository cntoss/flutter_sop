// SOP Reference: 04-dependency-injection.md
//
// AppInitializer registers all core (global) dependencies.
// Registration order follows the dependency chain:
// Storage -> Network -> Services -> Global Controllers

import 'package:get/get.dart';

import '../../core/config/app_config.dart';
import '../../core/network/api_client.dart';

class AppInitializer {
  static void init() {
    _injectDependencies();
  }

  static void _injectDependencies() {
    // 1. Configuration
    Get.put(AppConfiguration.staging, permanent: true);

    // 2. Network - DioApiClient (depends on config)
    final config = Get.find<AppConfiguration>();
    Get.put(DioApiClient(baseUrl: config.baseUrl), permanent: true);

    // In a real app, also register:
    // Get.put(FlutterSecureStorage(), permanent: true);
    // Get.put(Preferences(Get.find()), permanent: true);
    // Get.put(AppSharedPref(sharedPrefs), permanent: true);
    // Get.put(NotificationService(), permanent: true);
  }
}
