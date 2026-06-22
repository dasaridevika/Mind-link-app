class AchievementModel {
  final int id;
  final String title;
  final String description;
  final String iconPath;
  final bool unlocked;
  final DateTime? unlockedAt;

  const AchievementModel({
    required this.id,
    required this.title,
    required this.description,
    required this.iconPath,
    required this.unlocked,
    this.unlockedAt,
  });

  AchievementModel copyWith({
    int? id,
    String? title,
    String? description,
    String? iconPath,
    bool? unlocked,
    DateTime? unlockedAt,
  }) {
    return AchievementModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      iconPath: iconPath ?? this.iconPath,
      unlocked: unlocked ?? this.unlocked,
      unlockedAt: unlockedAt ?? this.unlockedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'icon_path': iconPath,
      'unlocked': unlocked ? 1 : 0,
      'unlocked_at': unlockedAt?.toIso8601String(),
    };
  }

  factory AchievementModel.fromMap(Map<String, dynamic> map) {
    return AchievementModel(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      iconPath: map['icon_path'],
      unlocked: map['unlocked'] == 1,
      unlockedAt: map['unlocked_at'] != null
          ? DateTime.parse(map['unlocked_at'])
          : null,
    );
  }

  @override
  String toString() {
    return 'AchievementModel(id: $id, title: $title, unlocked: $unlocked)';
  }
}