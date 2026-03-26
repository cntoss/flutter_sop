// SOP Reference: 04-dependency-injection.md
//
// Bindings register dependencies in order:
// RemoteSource -> Repository -> Controller
//
// Each depends on the previous. DioApiClient comes from global DI.

import 'package:get/get.dart';

import '../../../../core/network/api_client.dart';
import '../../data/repository/user_repository.dart';
import '../../data/source/user_remote_source.dart';
import 'user_controller.dart';

class UserBindings extends Bindings {
  @override
  void dependencies() {
    // 1. Remote Source (depends on global DioApiClient)
    Get.lazyPut(() => UserRemoteSource(Get.find<DioApiClient>()));

    // 2. Repository (depends on Remote Source)
    Get.lazyPut(() => UserRepository(Get.find<UserRemoteSource>()));

    // 3. Controller (depends on Repository)
    Get.put(UserController(repository: Get.find<UserRepository>()));
  }
}
