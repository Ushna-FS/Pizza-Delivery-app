import 'package:get/get.dart';
import 'package:pizza_store/pages/authentication/login.dart';
import 'package:pizza_store/pages/pizzaData.dart/displayPizza.dart';
import 'package:pizza_store/pages/splashScreen.dart';
import 'package:pizza_store/pages/userjourneyScreen.dart';
import 'AppRoutes.dart';


class AppPages {
  static final List<GetPage> pages = [
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.login, page: () => const Login()),
    GetPage(name: AppRoutes.pizzaList, page: () => PizzaListWidget()),
    GetPage(name: AppRoutes.userJourney, page: () =>UserJourneyScreen()),
   
  ];
}