// SOP Reference: 07-routing-and-navigation.md
//
// All routes defined in a single file with bindings.

import 'package:get/get.dart';

import '../../features/splash/presentation/controllers/splash_bindings.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../features/users/presentation/controllers/user_bindings.dart';
import '../../features/users/presentation/screens/user_list_screen.dart';
import '../../features/users/presentation/screens/user_detail_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String userList = '/users';
  static const String userDetail = '/users/detail';

  static final List<GetPage> pages = [
    GetPage(
      name: splash,
      page: () => const SplashScreen(),
      binding: SplashBindings(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: userList,
      page: () => const UserListScreen(),
      binding: UserBindings(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: userDetail,
      page: () => const UserDetailScreen(),
      transition: Transition.rightToLeft,
    ),
  ];
}
