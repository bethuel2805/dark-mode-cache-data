import 'package:learnbloc/data/models/anime/animes_model.dart';
import 'package:learnbloc/data/providers/anime/anime_provider.dart';

class AnimeRepository {
  final AnimeProvider _animeProvider = AnimeProvider();

  Future<Animes> getAllAnime() async {
    final jsonAnimeObject = await _animeProvider.getAnime();
    return Animes.fromJson(jsonAnimeObject);
  }
}