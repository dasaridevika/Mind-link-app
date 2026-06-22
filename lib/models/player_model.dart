import 'position.dart';

class PlayerModel {
  final String id;
  final String name;
  final String imagePath;

  Position currentPosition;
  final Position targetPosition;

  int moves;

  PlayerModel({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.currentPosition,
    required this.targetPosition,
    this.moves = 0,
  });

  void moveTo(Position newPosition) {
    currentPosition = newPosition;
    moves++;
  }

  bool get hasReachedTarget =>
      currentPosition == targetPosition;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'image_path': imagePath,
      'current_row': currentPosition.row,
      'current_col': currentPosition.col,
      'target_row': targetPosition.row,
      'target_col': targetPosition.col,
      'moves': moves,
    };
  }

  factory PlayerModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return PlayerModel(
      id: map['id'],
      name: map['name'],
      imagePath: map['image_path'],

      currentPosition: Position(
        row: map['current_row'],
        col: map['current_col'],
      ),

      targetPosition: Position(
        row: map['target_row'],
        col: map['target_col'],
      ),

      moves: map['moves'] ?? 0,
    );
  }

  @override
  String toString() {
    return '''
PlayerModel(
  name: $name,
  position: $currentPosition,
  target: $targetPosition,
  moves: $moves
)
''';
  }
}