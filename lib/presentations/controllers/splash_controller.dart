import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:learnbloc/app/routes/app_routes.dart';

class SplashController extends GetxController {
  var isLoading = true.obs;
  var opacity = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    _configureSystemUI();
    _startSplashSequence();
  }

  void _configureSystemUI() {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.blueGrey.shade900,
      systemNavigationBarColor: Colors.blueGrey.shade900,
    ));
  }

  Future<void> _startSplashSequence() async {
    // Animation d'entrée
    await Future.delayed(const Duration(milliseconds: 500));
    opacity(1.0);

    // Attente puis navigation
    await Future.delayed(const Duration(seconds: 5));
    navigateToHome();
  }

  void navigateToHome() {
    Get.offNamedUntil(AppRoutes.globalAppRoute, (route) => false);
  }

  // Optionnel: Méthode pour skip le splash
  void skipSplash() {
    navigateToHome();
  }
}