import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:learnbloc/presentations/views/anime/anime_view.dart';
import 'package:learnbloc/presentations/views/planet/planet_view.dart';

class GlobalAppController extends GetxController {
  var currentIndex = 0.obs;

  void changeTab(int index) {
    currentIndex(index);
  }

  Widget getCurrentView() {
    switch (currentIndex.value) {
      case 0:
        return PlanetView();  // ✅ Créé seulement quand nécessaire
      case 1:
        return AnimeView();   // ✅ Créé seulement quand nécessaire
      default:
        return PlanetView();
    }
  }
}