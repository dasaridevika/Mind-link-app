import 'package:flutter/material.dart';

import '../config/app_colors.dart';

class LevelCard extends StatelessWidget {
  final int levelNumber;
  final bool isUnlocked;
  final bool isCompleted;
  final int stars;
  final String difficulty;
  final VoidCallback onTap;

  const LevelCard({
    super.key,
    required this.levelNumber,
    required this.isUnlocked,
    required this.isCompleted,
    required this.stars,
    required this.difficulty,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isUnlocked ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(
          milliseconds: 200,
        ),
        decoration: BoxDecoration(
          color: isUnlocked
              ? AppColors.cardBackground
              : Colors.grey.shade800,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isUnlocked
                ? AppColors.bluePlayer
                : Colors.grey,
            width: 2,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.spaceEvenly,
            children: [

              // LEVEL NUMBER
              Text(
                'Level $levelNumber',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              // ICON
              Icon(
                isUnlocked
                    ? Icons.extension
                    : Icons.lock,
                color: isUnlocked
                    ? AppColors.goldAccent
                    : Colors.grey,
                size: 40,
              ),

              // STARS
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (index) => Icon(
                    Icons.star,
                    size: 18,
                    color: index < stars
                        ? Colors.amber
                        : Colors.grey,
                  ),
                ),
              ),

              // DIFFICULTY
              Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: _difficultyColor()
                      .withValues(alpha: 0.2),
                  borderRadius:
                      BorderRadius.circular(20),
                ),
                child: Text(
                  difficulty,
                  style: TextStyle(
                    color: _difficultyColor(),
                    fontWeight:
                        FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),

              // COMPLETED BADGE
              if (isCompleted)
                const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 22,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Color _difficultyColor() {
    switch (difficulty.toLowerCase()) {
      case 'easy':
        return Colors.green;

      case 'medium':
        return Colors.orange;

      case 'hard':
        return Colors.red;

      case 'expert':
        return Colors.purple;

      default:
        return Colors.blue;
    }
  }
}