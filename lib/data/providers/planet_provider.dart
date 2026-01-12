import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:learnbloc/core/constants/api_constants.dart';

class PlanetProvider {
  Future<List<dynamic>> getPlanets() async {
    final response = await http.get(
      Uri.parse('${ApiConstants.baseUrl}${ApiConstants.planetsEndpoint}'),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Erreur lors du chargement des planètes');
    }
  }
}
