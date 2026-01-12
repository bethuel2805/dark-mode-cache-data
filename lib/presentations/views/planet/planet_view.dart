import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:learnbloc/app/routes/app_routes.dart';
import 'package:learnbloc/presentations/controllers/planet_controller.dart';
import 'package:learnbloc/presentations/controllers/theme_controller.dart';

class PlanetView extends GetView<PlanetController> {
  final ThemeController themeController = Get.put(ThemeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Planètes'),
        actions: [
          Obx(() => IconButton(
            icon: Icon(
                themeController.isDarkMode.value
                    ? Icons.light_mode
                    : Icons.dark_mode
            ),
            onPressed: () => themeController.toggleTheme(),
            tooltip: themeController.isDarkMode.value
                ? 'Mode clair'
                : 'Mode sombre',
          )),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        }

        return ListView.builder(
          itemCount: controller.planets.length,
          itemBuilder: (context, index) {
            final planet = controller.planets[index];
            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                leading: Hero(
                  tag: 'planet_${planet.name}',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      planet.picture,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 60,
                          height: 60,
                          color: Colors.grey,
                          child: const Icon(Icons.error),
                        );
                      },
                    ),
                  ),
                ),
                title: Text(planet.name),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(planet.tagline),
                    Text('Distance du soleil: ${planet.distanceFromSun}'),
                  ],
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () => Get.toNamed(AppRoutes.planetDetail, arguments: planet),
              ),
            );
          },
        );
      }),
    );
  }
}