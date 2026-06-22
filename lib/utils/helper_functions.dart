// =============================
// LEVEL DIFFICULTY
// =============================

enum LevelDifficulty {
  easy,
  medium,
  hard,
  expert,
}

// =============================
// PLAYER TYPE
// =============================

enum PlayerType {
  blue,
  pink,
}

// =============================
// TILE TYPE
// =============================

enum TileType {
  empty,
  player,
  target,
  obstacle,
}

// =============================
// GAME STATUS
// =============================

enum GameStatus {
  notStarted,
  playing,
  paused,
  completed,
  failed,
}

// =============================
// MOVEMENT DIRECTION
// =============================

enum Direction {
  up,
  down,
  left,
  right,
}

// =============================
// ACHIEVEMENT TYPE
// =============================

enum AchievementType {
  firstVictory,
  starCollector,
  puzzleMaster,
  speedRunner,
  dailyWarrior,
  perfectionist,
}

// =============================
// SOUND TYPE
// =============================

enum SoundType {
  click,
  move,
  win,
  background,
}

// =============================
// SETTINGS OPTION
// =============================

enum SettingType {
  sound,
  music,
  vibration,
}

// =============================
// LEVEL STATE
// =============================

enum LevelState {
  locked,
  unlocked,
  completed,
}