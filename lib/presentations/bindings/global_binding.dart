import 'package:get/get.dart';
import 'package:learnbloc/presentations/controllers/global_app_controller.dart';

class GlobalBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GlobalAppController());
  }
}