import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:learnbloc/presentations/controllers/anime/anime_controller.dart';

class AnimeView extends GetView<AnimeControllerAdvanced> {
  const AnimeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dragon Ball Characters')),
      body: Obx(() {
        // ✅ Gestion du loading
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        // ✅ Gestion des erreurs
        if (controller.errorMessage.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Erreur: ${controller.errorMessage.value}'),
                ElevatedButton(
                  onPressed: () => controller.loadAllAnime(),
                  child: Text('Réessayer'),
                ),
              ],
            ),
          );
        }

        // ✅ Vérification si les données sont nulles
        if (controller.allAnime.value == null) {
          return Center(child: Text('Aucune donnée disponible'));
        }

        // ✅ Affichage des données
        final animeData = controller.allAnime.value!;
        return Column(
          children: [
            // Info pagination
            Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Page ${animeData.meta.currentPage} sur ${animeData.meta.totalPages} - ${animeData.meta.totalItems} personnages',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            // Liste des personnages
            Expanded(
              child: ListView.builder(
                itemCount: animeData.items.length,
                itemBuilder: (context, index) {
                  final character = animeData.items[index];
                  return Card(
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          character.image,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 60,
                              height: 60,
                              color: Colors.grey,
                              child: Icon(Icons.person),
                            );
                          },
                        ),
                      ),
                      title: Text(character.name),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Race: ${character.race}'),
                          Text('Ki: ${character.ki}'),
                          Text('Affiliation: ${character.affiliation.toString().split('.').last}'),
                        ],
                      ),
                      onTap: () {
                        // Navigation vers détail
                        Get.toNamed('/character-detail', arguments: character);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }),
    );
  }
}