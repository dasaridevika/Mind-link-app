class Position {
  final int row;
  final int col;

  const Position({
    required this.row,
    required this.col,
  });

  Position copyWith({
    int? row,
    int? col,
  }) {
    return Position(
      row: row ?? this.row,
      col: col ?? this.col,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'row': row,
      'col': col,
    };
  }

  factory Position.fromMap(Map<String, dynamic> map) {
    return Position(
      row: map['row'],
      col: map['col'],
    );
  }

  @override
  String toString() {
    return 'Position(row: $row, col: $col)';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Position &&
          runtimeType == other.runtimeType &&
          row == other.row &&
          col == other.col;

  @override
  int get hashCode => row.hashCode ^ col.hashCode;
}