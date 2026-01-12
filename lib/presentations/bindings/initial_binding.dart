import 'package:get/get.dart';
import 'package:learnbloc/presentations/controllers/theme_controller.dart';

class InitialBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(ThemeController(), permanent: true);
  }
}