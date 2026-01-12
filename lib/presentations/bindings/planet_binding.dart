import 'package:get/get.dart';
import 'package:learnbloc/presentations/controllers/planet_controller.dart';

class PlanetBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PlanetController());
  }
}