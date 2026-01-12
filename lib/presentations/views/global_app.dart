import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:learnbloc/presentations/controllers/global_app_controller.dart';
import "package:lucide_icons_flutter/lucide_icons.dart";

class GlobalApp extends GetView<GlobalAppController> {
  const GlobalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => controller.getCurrentView()),
      bottomNavigationBar: Obx(() => BottomNavigationBar(
        currentIndex: controller.currentIndex.value,
        onTap: controller.changeTab,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.globe),
            label: "Planet",
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.fan),
            label: "Animé",
          ),
        ],
      )),
    );
  }
}