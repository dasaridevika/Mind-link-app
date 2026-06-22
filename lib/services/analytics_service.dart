import 'package:sqflite/sqflite.dart';

import '../database/database_helper.dart';

class AnalyticsService {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  Future<Database> get _database async {
    return await _dbHelper.database;
  }

  /// Total completed levels
  Future<int> getCompletedLevels() async {
    final db = await _database;

    final result = await db.rawQuery('''
      SELECT COUNT(*) as count
      FROM player_progress
      WHERE completed = 1
    ''');

    return result.first['count'] as int;
  }

  /// Total stars earned
  Future<int> getTotalStars() async {
    final db = await _database;

    final result = await db.rawQuery('''
      SELECT COALESCE(SUM(stars), 0) as total
      FROM player_progress
    ''');

    return result.first['total'] as int;
  }

  /// Total moves used
  Future<int> getTotalMoves() async {
    final db = await _database;

    final result = await db.rawQuery('''
      SELECT COALESCE(SUM(moves), 0) as total
      FROM player_progress
    ''');

    return result.first['total'] as int;
  }

  /// Best score achieved
  Future<int> getBestScore() async {
    final db = await _database;

    final result = await db.rawQuery('''
      SELECT COALESCE(MAX(best_score), 0) as best
      FROM player_progress
    ''');

    return result.first['best'] as int;
  }

  /// Total hints used
  Future<int> getHintsUsed() async {
    final db = await _database;

    final result = await db.rawQuery('''
      SELECT COALESCE(SUM(hints_used), 0) as total
      FROM player_progress
    ''');

    return result.first['total'] as int;
  }

  /// Completion percentage
  Future<double> getCompletionRate() async {
    final db = await _database;

    final totalLevelsResult = await db.rawQuery('''
      SELECT COUNT(*) as total
      FROM levels
    ''');

    final completedLevelsResult = await db.rawQuery('''
      SELECT COUNT(*) as completed
      FROM player_progress
      WHERE completed = 1
    ''');

    final totalLevels =
        totalLevelsResult.first['total'] as int;

    final completedLevels =
        completedLevelsResult.first['completed'] as int;

    if (totalLevels == 0) {
      return 0;
    }

    return (completedLevels / totalLevels) * 100;
  }

  /// Most difficult level
  Future<int?> getMostDifficultLevel() async {
    final db = await _database;

    final result = await db.rawQuery('''
      SELECT level_id
      FROM player_progress
      ORDER BY moves DESC
      LIMIT 1
    ''');

    if (result.isEmpty) {
      return null;
    }

    return result.first['level_id'] as int;
  }

  /// Average moves per completed level
  Future<double> getAverageMoves() async {
    final db = await _database;

    final result = await db.rawQuery('''
      SELECT AVG(moves) as avg_moves
      FROM player_progress
      WHERE completed = 1
    ''');

    return (result.first['avg_moves'] ?? 0)
        .toDouble();
  }
}