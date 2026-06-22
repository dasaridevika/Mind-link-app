import 'package:flutter/material.dart';

import '../config/app_colors.dart';
import '../utils/constants.dart';

class GameGrid extends StatelessWidget {
  final int rows;
  final int cols;

  final int blueRow;
  final int blueCol;

  final int pinkRow;
  final int pinkCol;

  final int blueTargetRow;
  final int blueTargetCol;

  final int pinkTargetRow;
  final int pinkTargetCol;

  final List<Map<String, int>> obstacles;

  const GameGrid({
    super.key,
    required this.rows,
    required this.cols,
    required this.blueRow,
    required this.blueCol,
    required this.pinkRow,
    required this.pinkCol,
    required this.blueTargetRow,
    required this.blueTargetCol,
    required this.pinkTargetRow,
    required this.pinkTargetCol,
    required this.obstacles,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: rows * cols,
        gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: cols,
          crossAxisSpacing: 4,
          mainAxisSpacing: 4,
        ),
        itemBuilder: (context, index) {
          final row = index ~/ cols;
          final col = index % cols;

          return Container(
            decoration: BoxDecoration(
              color: AppColors.gridTile,
              borderRadius:
                  BorderRadius.circular(8),
              border: Border.all(
                color: AppColors.gridBorder,
              ),
            ),
            child: _buildTile(row, col),
          );
        },
      ),
    );
  }

  Widget _buildTile(int row, int col) {
    // Blue Player
    if (row == blueRow && col == blueCol) {
      return Padding(
        padding: const EdgeInsets.all(6),
        child: Image.asset(
          AppConstants.bluePlayerPath,
        ),
      );
    }

    // Pink Player
    if (row == pinkRow && col == pinkCol) {
      return Padding(
        padding: const EdgeInsets.all(6),
        child: Image.asset(
          AppConstants.pinkPlayerPath,
        ),
      );
    }

    // Blue Target
    if (row == blueTargetRow &&
        col == blueTargetCol) {
      return Padding(
        padding: const EdgeInsets.all(10),
        child: Image.asset(
          AppConstants.targetPath,
        ),
      );
    }

    // Pink Target
    if (row == pinkTargetRow &&
        col == pinkTargetCol) {
      return Padding(
        padding: const EdgeInsets.all(10),
        child: Image.asset(
          AppConstants.targetPath,
        ),
      );
    }

    // Obstacles
    for (final obstacle in obstacles) {
      if (obstacle['row'] == row &&
          obstacle['col'] == col) {
        return Padding(
          padding: const EdgeInsets.all(8),
          child: Image.asset(
            AppConstants.obstaclePath,
          ),
        );
      }
    }

    return const SizedBox.shrink();
  }
}