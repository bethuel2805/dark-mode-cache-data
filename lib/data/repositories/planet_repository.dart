import 'package:learnbloc/data/models/planet_model.dart';
import 'package:learnbloc/data/providers/planet_provider.dart';

class PlanetRepository {
  final PlanetProvider _provider = PlanetProvider();

  Future<List<Planet>> getAllPlanets() async {
    final jsonList = await _provider.getPlanets();
    return jsonList.map((json) => Planet.fromJson(json)).toList();
  }
}