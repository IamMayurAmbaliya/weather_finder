import 'package:get/get.dart';
import 'package:weather_finder/pages/favorite_page/favorite_page.dart';
import 'package:weather_finder/pages/home_page/home_page.dart';
import 'package:weather_finder/pages/save_page/save_page.dart';
import 'package:weather_finder/pages/splash_screen/splash_screen.dart';

class AppRoutes {
  //1.Private Named Constructor
  AppRoutes._();

  //2.Assign into static final object
  static final AppRoutes instance = AppRoutes._();

  // Initial route
  static String initial = "/home";

  //Pages Name
  static String splash = "/splash";
  static String home = "/home";
  static String save = "/save";
  static String favorite = "/favorite";

  List<GetPage> routes = [
    GetPage(name: AppRoutes.splash, page: () => SplashScreenPage()),
    GetPage(name: AppRoutes.home, page: () => HomePage()),
    GetPage(name: AppRoutes.save, page: () => SavePage()),
    GetPage(name: AppRoutes.favorite, page: () => FavoritePage()),
  ];
}
