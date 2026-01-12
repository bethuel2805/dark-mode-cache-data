import 'package:get/get.dart';
import 'package:learnbloc/presentations/controllers/planet_detail_controller.dart';

class PlanetDetailBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PlanetDetailController());
  }
}