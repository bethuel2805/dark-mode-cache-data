import 'package:get/get.dart';
import 'package:learnbloc/data/models/planet_model.dart';

class PlanetDetailController extends GetxController {
  late Planet planet;

  @override
  void onInit() {
    super.onInit();
    planet = Get.arguments as Planet;
  }
}
