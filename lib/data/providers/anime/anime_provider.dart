import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:learnbloc/core/constants/api_constants.dart';

class AnimeProvider {
  Future<dynamic> getAnime() async {
    final response = await http.get(Uri.parse('${ApiConstants.baseUrlAnime}${ApiConstants.charactersEndpoint}'));

    if(response.statusCode == 200){
      return jsonDecode(response.body);
    } else {
      throw Exception('Erreur lors du chargement des animes');
    }
  }

  Future<dynamic> getOneAnime({ required int id}) async {
    final response = await http.get(Uri.parse('${ApiConstants.baseUrlAnime}/${ApiConstants.charactersEndpoint}/$id'));

    if(response.statusCode == 200){
      return jsonDecode(response.body);
    } else {
      throw Exception("Erreur lors du chargement d'un anime");
    }
  }
}