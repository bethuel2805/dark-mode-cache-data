import 'package:get/get.dart';
import 'package:learnbloc/app/themes/app_theme.dart';
import 'package:learnbloc/core/services/storage_service.dart';

class ThemeController extends GetxController {
  final StorageService _storage = StorageService();

  var isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadTheme();
  }

  Future<void> loadTheme() async {
    final savedTheme = await _storage.getThemeMode();
    isDarkMode(savedTheme);
    Get.changeTheme(isDarkMode.value ? AppTheme.darkTheme : AppTheme.lightTheme);
  }

  void toggleTheme() {
    isDarkMode(!isDarkMode.value);
    Get.changeTheme(isDarkMode.value ? AppTheme.darkTheme : AppTheme.lightTheme);
    _storage.saveThemeMode(isDarkMode.value);
  }
}