class LevelModel {
  final int id;

  final int rows;
  final int cols;

  final int blueStartRow;
  final int blueStartCol;

  final int pinkStartRow;
  final int pinkStartCol;

  final int blueTargetRow;
  final int blueTargetCol;

  final int pinkTargetRow;
  final int pinkTargetCol;

  final String difficulty;

  const LevelModel({
    required this.id,
    required this.rows,
    required this.cols,

    required this.blueStartRow,
    required this.blueStartCol,

    required this.pinkStartRow,
    required this.pinkStartCol,

    required this.blueTargetRow,
    required this.blueTargetCol,

    required this.pinkTargetRow,
    required this.pinkTargetCol,

    required this.difficulty,
  });

  LevelModel copyWith({
    int? id,
    int? rows,
    int? cols,

    int? blueStartRow,
    int? blueStartCol,

    int? pinkStartRow,
    int? pinkStartCol,

    int? blueTargetRow,
    int? blueTargetCol,

    int? pinkTargetRow,
    int? pinkTargetCol,

    String? difficulty,
  }) {
    return LevelModel(
      id: id ?? this.id,
      rows: rows ?? this.rows,
      cols: cols ?? this.cols,

      blueStartRow: blueStartRow ?? this.blueStartRow,
      blueStartCol: blueStartCol ?? this.blueStartCol,

      pinkStartRow: pinkStartRow ?? this.pinkStartRow,
      pinkStartCol: pinkStartCol ?? this.pinkStartCol,

      blueTargetRow: blueTargetRow ?? this.blueTargetRow,
      blueTargetCol: blueTargetCol ?? this.blueTargetCol,

      pinkTargetRow: pinkTargetRow ?? this.pinkTargetRow,
      pinkTargetCol: pinkTargetCol ?? this.pinkTargetCol,

      difficulty: difficulty ?? this.difficulty,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'rows': rows,
      'cols': cols,

      'blue_start_row': blueStartRow,
      'blue_start_col': blueStartCol,

      'pink_start_row': pinkStartRow,
      'pink_start_col': pinkStartCol,

      'blue_target_row': blueTargetRow,
      'blue_target_col': blueTargetCol,

      'pink_target_row': pinkTargetRow,
      'pink_target_col': pinkTargetCol,

      'difficulty': difficulty,
    };
  }

  factory LevelModel.fromMap(Map<String, dynamic> map) {
    return LevelModel(
      id: map['id'],

      rows: map['rows'],
      cols: map['cols'],

      blueStartRow: map['blue_start_row'],
      blueStartCol: map['blue_start_col'],

      pinkStartRow: map['pink_start_row'],
      pinkStartCol: map['pink_start_col'],

      blueTargetRow: map['blue_target_row'],
      blueTargetCol: map['blue_target_col'],

      pinkTargetRow: map['pink_target_row'],
      pinkTargetCol: map['pink_target_col'],

      difficulty: map['difficulty'],
    );
  }

  @override
  String toString() {
    return 'LevelModel(id: $id, difficulty: $difficulty)';
  }
}