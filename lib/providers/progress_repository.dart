import 'package:sqflite/sqflite.dart';

import '../utils/constants.dart';
import 'database_helper.dart';

class ProgressRepository {
  final DatabaseHelper _dbHelper =
      DatabaseHelper.instance;

  Future<Database> get _db async =>
      await _dbHelper.database;

  // =========================
  // SAVE PROGRESS
  // =========================

  Future<int> saveProgress({
    required int levelId,
    required bool completed,
    required int stars,
    required int moves,
    required int bestScore,
    required int hintsUsed,
  }) async {
    final db = await _db;

    return await db.insert(
      AppConstants.playerProgressTable,
      {
        'level_id': levelId,
        'completed': completed ? 1 : 0,
        'stars': stars,
        'moves': moves,
        'best_score': bestScore,
        'hints_used': hintsUsed,
      },
      conflictAlgorithm:
          ConflictAlgorithm.replace,
    );
  }

  // =========================
  // GET LEVEL PROGRESS
  // =========================

  Future<Map<String, dynamic>?>
      getLevelProgress(
    int levelId,
  ) async {
    final db = await _db;

    final result = await db.query(
      AppConstants.playerProgressTable,
      where: 'level_id = ?',
      whereArgs: [levelId],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return result.first;
  }

  // =========================
  // GET ALL PROGRESS
  // =========================

  Future<List<Map<String, dynamic>>>
      getAllProgress() async {
    final db = await _db;

    return await db.query(
      AppConstants.playerProgressTable,
      orderBy: 'level_id ASC',
    );
  }

  // =========================
  // CHECK LEVEL COMPLETED
  // =========================

  Future<bool> isLevelCompleted(
    int levelId,
  ) async {
    final progress =
        await getLevelProgress(levelId);

    if (progress == null) {
      return false;
    }

    return progress['completed'] == 1;
  }

  // =========================
  // GET STARS FOR LEVEL
  // =========================

  Future<int> getStarsForLevel(
    int levelId,
  ) async {
    final progress =
        await getLevelProgress(levelId);

    if (progress == null) {
      return 0;
    }

    return progress['stars'] as int;
  }

  // =========================
  // TOTAL STARS
  // =========================

  Future<int> getTotalStars() async {
    final db = await _db;

    final result = await db.rawQuery('''
      SELECT COALESCE(
        SUM(stars),
        0
      ) AS total
      FROM ${AppConstants.playerProgressTable}
    ''');

    return result.first['total'] as int;
  }

  // =========================
  // COMPLETED LEVEL COUNT
  // =========================

  Future<int>
      getCompletedLevelsCount() async {
    final db = await _db;

    final result = await db.rawQuery('''
      SELECT COUNT(*) AS count
      FROM ${AppConstants.playerProgressTable}
      WHERE completed = 1
    ''');

    return result.first['count'] as int;
  }

  // =========================
  // TOTAL MOVES
  // =========================

  Future<int> getTotalMoves() async {
    final db = await _db;

    final result = await db.rawQuery('''
      SELECT COALESCE(
        SUM(moves),
        0
      ) AS total
      FROM ${AppConstants.playerProgressTable}
    ''');

    return result.first['total'] as int;
  }

  // =========================
  // BEST SCORE
  // =========================

  Future<int> getBestScore() async {
    final db = await _db;

    final result = await db.rawQuery('''
      SELECT COALESCE(
        MAX(best_score),
        0
      ) AS best
      FROM ${AppConstants.playerProgressTable}
    ''');

    return result.first['best'] as int;
  }

  // =========================
  // TOTAL HINTS USED
  // =========================

  Future<int> getTotalHintsUsed()
      async {
    final db = await _db;

    final result = await db.rawQuery('''
      SELECT COALESCE(
        SUM(hints_used),
        0
      ) AS total
      FROM ${AppConstants.playerProgressTable}
    ''');

    return result.first['total'] as int;
  }

  // =========================
  // UPDATE STARS
  // =========================

  Future<int> updateStars(
    int levelId,
    int stars,
  ) async {
    final db = await _db;

    return await db.update(
      AppConstants.playerProgressTable,
      {
        'stars': stars,
      },
      where: 'level_id = ?',
      whereArgs: [levelId],
    );
  }

  // =========================
  // DELETE LEVEL PROGRESS
  // =========================

  Future<int> deleteProgress(
    int levelId,
  ) async {
    final db = await _db;

    return await db.delete(
      AppConstants.playerProgressTable,
      where: 'level_id = ?',
      whereArgs: [levelId],
    );
  }

  // =========================
  // RESET ALL PROGRESS
  // =========================

  Future<int> resetProgress() async {
    final db = await _db;

    return await db.delete(
      AppConstants.playerProgressTable,
    );
  }
}