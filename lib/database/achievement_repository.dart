import 'package:sqflite/sqflite.dart';

import '../models/achievement_model.dart';
import '../utils/constants.dart';
import 'database_helper.dart';

class AchievementRepository {
  final DatabaseHelper _dbHelper =
      DatabaseHelper.instance;

  Future<Database> get _database async {
    return await _dbHelper.database;
  }

  // ==========================
  // INSERT ACHIEVEMENT
  // ==========================

  Future<int> insertAchievement(
    AchievementModel achievement,
  ) async {
    final db = await _database;

    return await db.insert(
      AppConstants.achievementsTable,
      achievement.toMap(),
      conflictAlgorithm:
          ConflictAlgorithm.replace,
    );
  }

  // ==========================
  // INSERT DEFAULT ACHIEVEMENTS
  // ==========================

  Future<void> seedAchievements() async {
    final count =
        await getAchievementCount();

    if (count > 0) {
      return;
    }

    final achievements = [
      AchievementModel(
        id: 1,
        title: 'First Victory',
        description:
            'Complete your first level',
        iconPath:
            'assets/images/achievement_1.png',
        unlocked: false,
      ),

      AchievementModel(
        id: 2,
        title: 'Star Collector',
        description:
            'Earn 25 stars',
        iconPath:
            'assets/images/achievement_2.png',
        unlocked: false,
      ),

      AchievementModel(
        id: 3,
        title: 'Puzzle Master',
        description:
            'Complete all levels',
        iconPath:
            'assets/images/achievement_3.png',
        unlocked: false,
      ),

      AchievementModel(
        id: 4,
        title: 'Speed Runner',
        description:
            'Finish a level in under 10 moves',
        iconPath:
            'assets/images/achievement_4.png',
        unlocked: false,
      ),
    ];

    for (final achievement
        in achievements) {
      await insertAchievement(
        achievement,
      );
    }
  }

  // ==========================
  // GET ALL ACHIEVEMENTS
  // ==========================

  Future<List<AchievementModel>>
      getAllAchievements() async {
    final db = await _database;

    final result = await db.query(
      AppConstants.achievementsTable,
      orderBy: 'id ASC',
    );

    return result
        .map(
          (e) =>
              AchievementModel.fromMap(e),
        )
        .toList();
  }

  // ==========================
  // GET ACHIEVEMENT BY ID
  // ==========================

  Future<AchievementModel?>
      getAchievementById(
    int id,
  ) async {
    final db = await _database;

    final result = await db.query(
      AppConstants.achievementsTable,
      where: 'id = ?',
      whereArgs: [id],
    );

    if (result.isEmpty) {
      return null;
    }

    return AchievementModel.fromMap(
      result.first,
    );
  }

  // ==========================
  // UNLOCK ACHIEVEMENT
  // ==========================

  Future<void> unlockAchievement(
    int id,
  ) async {
    final db = await _database;

    await db.update(
      AppConstants.achievementsTable,
      {
        'unlocked': 1,
        'unlocked_at':
            DateTime.now()
                .toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ==========================
  // GET UNLOCKED ACHIEVEMENTS
  // ==========================

  Future<List<AchievementModel>>
      getUnlockedAchievements() async {
    final db = await _database;

    final result = await db.query(
      AppConstants.achievementsTable,
      where: 'unlocked = ?',
      whereArgs: [1],
    );

    return result
        .map(
          (e) =>
              AchievementModel.fromMap(e),
        )
        .toList();
  }

  // ==========================
  // GET UNLOCKED COUNT
  // ==========================

  Future<int>
      getUnlockedAchievementCount() async {
    final db = await _database;

    final result = await db.rawQuery('''
      SELECT COUNT(*) as count
      FROM ${AppConstants.achievementsTable}
      WHERE unlocked = 1
    ''');

    return result.first['count']
        as int;
  }

  // ==========================
  // TOTAL ACHIEVEMENTS
  // ==========================

  Future<int> getAchievementCount()
      async {
    final db = await _database;

    final result = await db.rawQuery('''
      SELECT COUNT(*) as count
      FROM ${AppConstants.achievementsTable}
    ''');

    return result.first['count']
        as int;
  }

  // ==========================
  // RESET ACHIEVEMENTS
  // ==========================

  Future<void>
      resetAchievements() async {
    final db = await _database;

    await db.update(
      AppConstants.achievementsTable,
      {
        'unlocked': 0,
        'unlocked_at': null,
      },
    );
  }

  // ==========================
  // DELETE ALL ACHIEVEMENTS
  // ==========================

  Future<int>
      deleteAllAchievements() async {
    final db = await _database;

    return await db.delete(
      AppConstants.achievementsTable,
    );
  }
}