import 'package:learnbloc/presentations/controllers/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: GestureDetector(
          onTap: () => controller.skipSplash(),
          child: Stack(
            children: [
              Container(
                height: Get.height,
                width: Get.width,
                decoration: BoxDecoration(
                  color: Colors.blueGrey.shade900,
                  image: const DecorationImage(
                    image: AssetImage('assets/cover_app_splash.png'),
                  ),
                ),
              ),
              // ✅ Animation avec Obx
              const Positioned(
                bottom: 20,
                left: 0,
                right: 0,
                child: Column(
                  children: [
                    Text(
                      "By",
                      style: TextStyle(color: Colors.white),
                    ),
                    Text(
                      "Altaïr VBA",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
