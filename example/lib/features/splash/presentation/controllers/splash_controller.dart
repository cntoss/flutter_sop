// SOP Reference: 07-routing-and-navigation.md
//
// Splash controller handles auth check and initial navigation.
// In a real app: check token → navigate to home or login.

import 'package:get/get.dart';

import '../../../../core/routes/app_routes.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    _navigateAfterDelay();
  }

  Future<void> _navigateAfterDelay() async {
    await Future.delayed(const Duration(seconds: 2));

    // In a real app:
    // final token = await preferences.getAccessToken();
    // if (token != null) {
    //   Get.offAllNamed(AppRoutes.home);
    // } else {
    //   Get.offAllNamed(AppRoutes.login);
    // }

    Get.offAllNamed(AppRoutes.userList);
  }
}
