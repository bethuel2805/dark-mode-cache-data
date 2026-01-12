import 'package:get/get.dart';
import 'package:learnbloc/presentations/controllers/splash_controller.dart';

class SplashBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(SplashController());
  }
}