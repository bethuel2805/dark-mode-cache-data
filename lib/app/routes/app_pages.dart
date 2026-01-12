import 'package:get/get.dart';
import 'package:learnbloc/app/routes/app_routes.dart';
import 'package:learnbloc/presentations/bindings/planet_binding.dart';
import 'package:learnbloc/presentations/bindings/planet_detail_binding.dart';
import 'package:learnbloc/presentations/bindings/splash_binding.dart';
import 'package:learnbloc/presentations/controllers/anime/anime_controller.dart';
import 'package:learnbloc/presentations/controllers/global_app_controller.dart';
import 'package:learnbloc/presentations/controllers/planet_controller.dart';
import 'package:learnbloc/presentations/views/global_app.dart';
import 'package:learnbloc/presentations/views/planet/planet_detail_view.dart';
import 'package:learnbloc/presentations/views/planet/planet_view.dart';
import 'package:learnbloc/presentations/views/splash_screen.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.globalAppRoute,
      page: () => const GlobalApp(),
      binding: BindingsBuilder(() {
        Get.put(GlobalAppController());
        Get.put(PlanetController());
        Get.put(AnimeControllerAdvanced());
      }),
    ),
    GetPage(
      name: '/',
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.splashScreen,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: AppRoutes.planets,
      page: () => PlanetView(),
      binding: PlanetBinding(),
    ),
    GetPage(
      name: AppRoutes.planetDetail,
      page: () => PlanetDetailView(),
      binding: PlanetDetailBinding(),
    ),
  ];
}