import 'package:shared_preferences/shared_preferences.dart';

class ProgressService {
  static const String unlockedLevelKey = 'unlocked_level';

  static Future<int> getUnlockedLevel() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getInt(unlockedLevelKey) ?? 1;
  }

  static Future<void> unlockNextLevel(
      int currentLevel) async {
    final prefs = await SharedPreferences.getInstance();

    int unlocked =
        prefs.getInt(unlockedLevelKey) ?? 1;

    if (currentLevel >= unlocked) {
      await prefs.setInt(
        unlockedLevelKey,
        currentLevel + 1,
      );
    }
  }
}