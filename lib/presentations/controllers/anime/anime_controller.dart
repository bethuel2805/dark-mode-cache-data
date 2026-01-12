import 'package:get/get.dart';
import 'package:learnbloc/data/models/anime/animes_model.dart';
import 'package:learnbloc/data/repositories/anime/anime_repository.dart';

class AnimeControllerAdvanced extends GetxController {
  final AnimeRepository _animeRepository = AnimeRepository();

  Rx<Animes?> allAnime = Rx<Animes?>(null);
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var currentPage = 1.obs;

  @override
  void onInit() {
    super.onInit();
    loadAllAnime();
  }

  Future<void> loadAllAnime({int page = 1}) async {
    try {
      isLoading(true);
      errorMessage('');
      currentPage(page);

      // Modifie ton provider pour accepter la pagination
      final result = await _animeRepository.getAllAnime();
      allAnime(result);
    } catch (e) {
      errorMessage('Erreur: ${e.toString()}');
      print('Erreur complète: $e');
    } finally {
      isLoading(false);
    }
  }

  void nextPage() {
    if (allAnime.value != null && currentPage.value < allAnime.value!.meta.totalPages) {
      loadAllAnime(page: currentPage.value + 1);
    }
  }

  void previousPage() {
    if (currentPage.value > 1) {
      loadAllAnime(page: currentPage.value - 1);
    }
  }
}