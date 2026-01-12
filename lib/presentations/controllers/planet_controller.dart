import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:learnbloc/data/models/planet_model.dart';
import 'package:learnbloc/data/repositories/planet_repository.dart';

class PlanetController extends GetxController {
  final PlanetRepository _repository = PlanetRepository();

  var isLoading = false.obs;
  var planets = <Planet>[].obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadPlanets();
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.white
    ));
  }

  Future<void> loadPlanets() async {
    try {
      isLoading(true);
      errorMessage('');
      final result = await _repository.getAllPlanets();
      planets(result);
    } catch (e) {
      errorMessage('Erreur: ${e.toString()}');
    } finally {
      isLoading(false);
    }
  }
}