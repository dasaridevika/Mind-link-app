import 'package:flutter/material.dart';
import '../data/levels.dart';
import '../services/progress_service.dart';
import '../widgets/level_card.dart';
import 'game_screen.dart';

class LevelSelectScreen extends StatefulWidget {
  const LevelSelectScreen({super.key});

  @override
  State<LevelSelectScreen> createState() =>
      _LevelSelectScreenState();
}

class _LevelSelectScreenState
    extends State<LevelSelectScreen> {

  int unlockedLevel = 1;

  @override
  void initState() {
    super.initState();
    loadProgress();
  }

  Future<void> loadProgress() async {
    unlockedLevel =
        await ProgressService.getUnlockedLevel();

    setState(() {});
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/images/mind_link_app_logo.png',
              height: 28,
            ),
            const SizedBox(width: 8),
            const Text('Select Level'),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 10),

            Image.asset(
              'assets/images/mind_link_app_logo.png',
              height: 80,
            ),

            const SizedBox(height: 10),

            const Text(
              'Select Level',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: GridView.builder(
                itemCount: levels.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 1.1,
                ),
                itemBuilder: (context, index) {
                  final level = index + 1;

                  final bool isUnlocked =
                      level <= unlockedLevel;

                  final bool isCompleted =
                      level < unlockedLevel;

                  String difficulty;

                  if (level <= 20) {
                    difficulty = 'Easy';
                  } else if (level <= 41) {
                    difficulty = 'Medium';
                  } else {
                    difficulty = 'Hard';
                  }

                  return LevelCard(
                    levelNumber: level,
                    isUnlocked: isUnlocked,
                    isCompleted: isCompleted,
                    stars: isCompleted ? 3 : 0,
                    difficulty: difficulty,
                    onTap: () async {
                      if (!isUnlocked) return;

                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => GameScreen(
                            levelNumber: level,
                          ),
                        ),
                      );

                      loadProgress();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}