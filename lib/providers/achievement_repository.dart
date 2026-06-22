import 'package:sqflite/sqflite.dart';

import '../models/level_model.dart';
import '../utils/constants.dart';
import 'database_helper.dart';

class LevelRepository {
  final DatabaseHelper _dbHelper =
      DatabaseHelper.instance;

  Future<Database> get _db async =>
      await _dbHelper.database;

  // =========================
  // INSERT LEVEL
  // =========================

  Future<int> insertLevel(
    LevelModel level,
  ) async {
    final db = await _db;

    return await db.insert(
      AppConstants.levelsTable,
      level.toMap(),
      conflictAlgorithm:
          ConflictAlgorithm.replace,
    );
  }

  // =========================
  // INSERT MULTIPLE LEVELS
  // =========================

  Future<void> insertLevels(
    List<LevelModel> levels,
  ) async {
    final db = await _db;

    final batch = db.batch();

    for (final level in levels) {
      batch.insert(
        AppConstants.levelsTable,
        level.toMap(),
        conflictAlgorithm:
            ConflictAlgorithm.replace,
      );
    }

    await batch.commit(
      noResult: true,
    );
  }

  // =========================
  // GET ALL LEVELS
  // =========================

  Future<List<LevelModel>>
      getAllLevels() async {
    final db = await _db;

    final result = await db.query(
      AppConstants.levelsTable,
      orderBy: 'id ASC',
    );

    return result
        .map(
          (e) => LevelModel.fromMap(e),
        )
        .toList();
  }

  // =========================
  // GET LEVEL BY ID
  // =========================

  Future<LevelModel?> getLevel(
    int levelId,
  ) async {
    final db = await _db;

    final result = await db.query(
      AppConstants.levelsTable,
      where: 'id = ?',
      whereArgs: [levelId],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return LevelModel.fromMap(
      result.first,
    );
  }

  // =========================
  // CHECK LEVEL EXISTS
  // =========================

  Future<bool> levelExists(
    int levelId,
  ) async {
    final level =
        await getLevel(levelId);

    return level != null;
  }

  // =========================
  // TOTAL LEVEL COUNT
  // =========================

  Future<int> getLevelCount()
      async {
    final db = await _db;

    final result = await db.rawQuery(
      '''
      SELECT COUNT(*) as count
      FROM ${AppConstants.levelsTable}
      ''',
    );

    return result.first['count']
        as int;
  }

  // =========================
  // UPDATE LEVEL
  // =========================

  Future<int> updateLevel(
    LevelModel level,
  ) async {
    final db = await _db;

    return await db.update(
      AppConstants.levelsTable,
      level.toMap(),
      where: 'id = ?',
      whereArgs: [level.id],
    );
  }

  // =========================
  // DELETE LEVEL
  // =========================

  Future<int> deleteLevel(
    int levelId,
  ) async {
    final db = await _db;

    return await db.delete(
      AppConstants.levelsTable,
      where: 'id = ?',
      whereArgs: [levelId],
    );
  }

  // =========================
  // DELETE ALL LEVELS
  // =========================

  Future<int> deleteAllLevels()
      async {
    final db = await _db;

    return await db.delete(
      AppConstants.levelsTable,
    );
  }

  // =========================
  // SEED DEMO LEVELS
  // =========================

  Future<void> seedDemoLevels()
      async {
    final count =
        await getLevelCount();

    if (count > 0) {
      return;
    }

    final levels = [
      LevelModel(
        id: 1,
        rows: 4,
        cols: 4,
        blueStartRow: 0,
        blueStartCol: 3,
        pinkStartRow: 3,
        pinkStartCol: 0,
        blueTargetRow: 3,
        blueTargetCol: 3,
        pinkTargetRow: 0,
        pinkTargetCol: 0,
        difficulty: 'Easy',
      ),

      LevelModel(
        id: 2,
        rows: 4,
        cols: 4,
        blueStartRow: 0,
        blueStartCol: 2,
        pinkStartRow: 3,
        pinkStartCol: 1,
        blueTargetRow: 3,
        blueTargetCol: 2,
        pinkTargetRow: 0,
        pinkTargetCol: 1,
        difficulty: 'Easy',
      ),

      LevelModel(
        id: 3,
        rows: 5,
        cols: 5,
        blueStartRow: 0,
        blueStartCol: 4,
        pinkStartRow: 4,
        pinkStartCol: 0,
        blueTargetRow: 4,
        blueTargetCol: 4,
        pinkTargetRow: 0,
        pinkTargetCol: 0,
        difficulty: 'Medium',
      ),
    ];

    await insertLevels(levels);
  }
}