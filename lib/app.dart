import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_finder/routes/app_routes.dart';
import 'package:weather_finder/utils/custom_themes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: CustomThemes.lightTheme,
      darkTheme: CustomThemes.darkTheme,
      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.initial,
      getPages: AppRoutes.instance.routes,
    );
  }
}
