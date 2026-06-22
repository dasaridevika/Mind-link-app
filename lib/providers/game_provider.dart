import 'package:flutter/material.dart';

import '../models/position.dart';
import '../models/level_model.dart';

class GameProvider extends ChangeNotifier {
  late LevelModel currentLevel;

  late Position bluePosition;
  late Position pinkPosition;

  late Position blueTarget;
  late Position pinkTarget;

  int moveCount = 0;

  bool levelCompleted = false;

  // =========================
  // LOAD LEVEL
  // =========================

  void loadLevel(LevelModel level) {
    currentLevel = level;

    bluePosition = Position(
      row: level.blueStartRow,
      col: level.blueStartCol,
    );

    pinkPosition = Position(
      row: level.pinkStartRow,
      col: level.pinkStartCol,
    );

    blueTarget = Position(
      row: level.blueTargetRow,
      col: level.blueTargetCol,
    );

    pinkTarget = Position(
      row: level.pinkTargetRow,
      col: level.pinkTargetCol,
    );

    moveCount = 0;
    levelCompleted = false;

    notifyListeners();
  }

  // =========================
  // MOVE UP
  // =========================

  void moveUp() {
    _move(
      blueRowDelta: -1,
      blueColDelta: 0,
      pinkRowDelta: 1,
      pinkColDelta: 0,
    );
  }

  // =========================
  // MOVE DOWN
  // =========================

  void moveDown() {
    _move(
      blueRowDelta: 1,
      blueColDelta: 0,
      pinkRowDelta: -1,
      pinkColDelta: 0,
    );
  }

  // =========================
  // MOVE LEFT
  // =========================

  void moveLeft() {
    _move(
      blueRowDelta: 0,
      blueColDelta: -1,
      pinkRowDelta: 0,
      pinkColDelta: 1,
    );
  }

  // =========================
  // MOVE RIGHT
  // =========================

  void moveRight() {
    _move(
      blueRowDelta: 0,
      blueColDelta: 1,
      pinkRowDelta: 0,
      pinkColDelta: -1,
    );
  }

  // =========================
  // MAIN MOVE LOGIC
  // =========================

  void _move({
    required int blueRowDelta,
    required int blueColDelta,
    required int pinkRowDelta,
    required int pinkColDelta,
  }) {
    if (levelCompleted) return;

    final newBlue = Position(
      row: bluePosition.row + blueRowDelta,
      col: bluePosition.col + blueColDelta,
    );

    final newPink = Position(
      row: pinkPosition.row + pinkRowDelta,
      col: pinkPosition.col + pinkColDelta,
    );

    if (_isValidPosition(newBlue)) {
      bluePosition = newBlue;
    }

    if (_isValidPosition(newPink)) {
      pinkPosition = newPink;
    }

    moveCount++;

    _checkWinCondition();

    notifyListeners();
  }

  // =========================
  // GRID BOUNDARY CHECK
  // =========================

  bool _isValidPosition(
    Position position,
  ) {
    return position.row >= 0 &&
        position.row < currentLevel.rows &&
        position.col >= 0 &&
        position.col < currentLevel.cols;
  }

  // =========================
  // WIN CONDITION
  // =========================

  void _checkWinCondition() {
    if (bluePosition == blueTarget &&
        pinkPosition == pinkTarget) {
      levelCompleted = true;
    }
  }

  // =========================
  // RESTART LEVEL
  // =========================

  void restartLevel() {
    loadLevel(currentLevel);
  }

  // =========================
  // RESET GAME
  // =========================

  void resetGame() {
    moveCount = 0;
    levelCompleted = false;

    notifyListeners();
  }
}