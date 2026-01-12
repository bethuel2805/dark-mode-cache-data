import 'package:get/get.dart';
import 'package:learnbloc/presentations/controllers/anime/anime_controller.dart';

class AnimeBinding implements Bindings{
  @override
  void dependencies() {
    Get.put(()=> AnimeControllerAdvanced());
  }
}