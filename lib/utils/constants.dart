import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/level_model.dart';

class LevelLoader {
  LevelLoader._();

  static final LevelLoader instance =
      LevelLoader._();

  Future<LevelModel> loadLevel(int levelId) async {
    final jsonString = await rootBundle.loadString(
      'assets/levels/level_$levelId.json',
    );

    final Map<String, dynamic> jsonData =
        jsonDecode(jsonString);

    return LevelModel.fromMap(jsonData);
  }

  Future<List<LevelModel>> loadLevels(
      int totalLevels) async {
    List<LevelModel> levels = [];

    for (int i = 1; i <= totalLevels; i++) {
      try {
        final level = await loadLevel(i);
        levels.add(level);
      } catch (e) {
        print(
          'Failed to load level $i: $e',
        );
      }
    }

    return levels;
  }
}