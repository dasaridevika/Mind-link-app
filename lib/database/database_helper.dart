import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../utils/constants.dart';

class DatabaseHelper {
  DatabaseHelper._();

  static final DatabaseHelper instance =
      DatabaseHelper._();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath =
        await getDatabasesPath();

    final path = join(
      databasePath,
      AppConstants.databaseName,
    );

    return await openDatabase(
      path,
      version: AppConstants.databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      onConfigure: (db) async {
        await db.execute(
          'PRAGMA foreign_keys = ON',
        );
      },
    );
  }

  Future<void> _onCreate(
    Database db,
    int version,
  ) async {
    // =====================
    // LEVELS TABLE
    // =====================

    await db.execute('''
      CREATE TABLE ${AppConstants.levelsTable}(
        id INTEGER PRIMARY KEY,

        rows INTEGER NOT NULL,
        cols INTEGER NOT NULL,

        blue_start_row INTEGER NOT NULL,
        blue_start_col INTEGER NOT NULL,

        pink_start_row INTEGER NOT NULL,
        pink_start_col INTEGER NOT NULL,

        blue_target_row INTEGER NOT NULL,
        blue_target_col INTEGER NOT NULL,

        pink_target_row INTEGER NOT NULL,
        pink_target_col INTEGER NOT NULL,

        difficulty TEXT NOT NULL
      )
    ''');

    // =====================
    // PLAYER PROGRESS
    // =====================

    await db.execute('''
      CREATE TABLE ${AppConstants.playerProgressTable}(
        level_id INTEGER PRIMARY KEY,

        completed INTEGER DEFAULT 0,
        stars INTEGER DEFAULT 0,
        moves INTEGER DEFAULT 0,
        best_score INTEGER DEFAULT 0,
        hints_used INTEGER DEFAULT 0,

        FOREIGN KEY(level_id)
        REFERENCES ${AppConstants.levelsTable}(id)
      )
    ''');

    // =====================
    // ACHIEVEMENTS
    // =====================

    await db.execute('''
      CREATE TABLE ${AppConstants.achievementsTable}(
        id INTEGER PRIMARY KEY,

        title TEXT NOT NULL,
        description TEXT NOT NULL,

        icon_path TEXT NOT NULL,

        unlocked INTEGER DEFAULT 0,
        unlocked_at TEXT
      )
    ''');

    // =====================
    // SETTINGS
    // =====================

    await db.execute('''
      CREATE TABLE settings(
        id INTEGER PRIMARY KEY,

        sound_enabled INTEGER DEFAULT 1,
        music_enabled INTEGER DEFAULT 1,
        vibration_enabled INTEGER DEFAULT 1
      )
    ''');

    await _insertDefaultSettings(db);
  }

  Future<void> _onUpgrade(
    Database db,
    int oldVersion,
    int newVersion,
  ) async {
    // Future database migrations
  }

  Future<void> _insertDefaultSettings(
    Database db,
  ) async {
    await db.insert(
      'settings',
      {
        'id': 1,
        'sound_enabled': 1,
        'music_enabled': 1,
        'vibration_enabled': 1,
      },
    );
  }

  Future<void> closeDatabase() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }
}