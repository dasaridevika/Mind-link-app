class LevelData {
  final int blueStart;
  final int pinkStart;
  final int blueTarget;
  final int pinkTarget;
  final List<int> obstacles;

  const LevelData({
    required this.blueStart,
    required this.pinkStart,
    required this.blueTarget,
    required this.pinkTarget,
    required this.obstacles,
  });
}

final List<LevelData> levels = List.generate(
  200,
  (index) {
    int level = index + 1;

    return LevelData(
      blueStart: (level * 3) % 16,
      pinkStart: (level * 7) % 16,
      blueTarget: 0,
      pinkTarget: 15,
      obstacles: List.generate(
        level ~/ 10,
        (i) => ((level * (i + 2)) % 16),
      ).where((e) => e != 0 && e != 15).toList(),
    );
  },
);