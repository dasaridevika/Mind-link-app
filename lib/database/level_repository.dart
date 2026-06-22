import 'package:sqflite/sqflite.dart';

import '../models/level_model.dart';
import '../utils/constants.dart';
import 'database_helper.dart';

class LevelRepository {
  final DatabaseHelper _dbHelper =
      DatabaseHelper.instance;

  Future<Database> get _database async {
    return await _dbHelper.database;
  }

  // ==========================
  // INSERT LEVEL
  // ==========================

  Future<int> insertLevel(
    LevelModel level,
  ) async {
    final db = await _database;

    return await db.insert(
      AppConstants.levelsTable,
      level.toMap(),
      conflictAlgorithm:
          ConflictAlgorithm.replace,
    );
  }

  // ==========================
  // INSERT MULTIPLE LEVELS
  // ==========================

  Future<void> insertLevels(
    List<LevelModel> levels,
  ) async {
    final db = await _database;

    Batch batch = db.batch();

    for (final level in levels) {
      batch.insert(
        AppConstants.levelsTable,
        level.toMap(),
        conflictAlgorithm:
            ConflictAlgorithm.replace,
      );
    }

    await batch.commit();
  }

  // ==========================
  // GET ALL LEVELS
  // ==========================

  Future<List<LevelModel>> getAllLevels() async {
    final db = await _database;

    final result = await db.query(
      AppConstants.levelsTable,
      orderBy: 'id ASC',
    );

    return result
        .map(
          (map) => LevelModel.fromMap(map),
        )
        .toList();
  }

  // ==========================
  // GET LEVEL BY ID
  // ==========================

  Future<LevelModel?> getLevelById(
    int id,
  ) async {
    final db = await _database;

    final result = await db.query(
      AppConstants.levelsTable,
      where: 'id = ?',
      whereArgs: [id],
    );

    if (result.isEmpty) {
      return null;
    }

    return LevelModel.fromMap(
      result.first,
    );
  }

  // ==========================
  // LEVEL EXISTS
  // ==========================

  Future<bool> levelExists(
    int id,
  ) async {
    final level =
        await getLevelById(id);

    return level != null;
  }

  // ==========================
  // TOTAL LEVEL COUNT
  // ==========================

  Future<int> getLevelCount() async {
    final db = await _database;

    final result = await db.rawQuery(
      '''
      SELECT COUNT(*) as count
      FROM ${AppConstants.levelsTable}
      ''',
    );

    return result.first['count'] as int;
  }

  // ==========================
  // DELETE LEVEL
  // ==========================

  Future<int> deleteLevel(
    int id,
  ) async {
    final db = await _database;

    return await db.delete(
      AppConstants.levelsTable,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ==========================
  // DELETE ALL LEVELS
  // ==========================

  Future<int> deleteAllLevels() async {
    final db = await _database;

    return await db.delete(
      AppConstants.levelsTable,
    );
  }

  // ==========================
  // SEED INITIAL LEVELS
  // ==========================

  Future<void> seedLevels() async {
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
        blueStartCol: 3,

        pinkStartRow: 3,
        pinkStartCol: 0,

        blueTargetRow: 3,
        blueTargetCol: 3,

        pinkTargetRow: 0,
        pinkTargetCol: 0,

        difficulty: 'Easy',
      ),
    ];

    await insertLevels(levels);
  }
}