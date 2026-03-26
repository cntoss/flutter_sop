// SOP Reference: 02-architecture.md, 04-dependency-injection.md
//
// App entry point.
// 1. Initialize core dependencies via AppInitializer
// 2. Configure GetMaterialApp with theme and named routes

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'features/app/app_initializer.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // SOP: Initialize core dependencies before runApp
  AppInitializer.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'SOP Example',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: AppRoutes.splash,
      getPages: AppRoutes.pages,
    );
  }
}
