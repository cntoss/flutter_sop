// SOP Reference: 04-dependency-injection.md

import 'package:get/get.dart';

import 'splash_controller.dart';

class SplashBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(SplashController());
  }
}
