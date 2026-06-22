import 'package:flutter/material.dart';

import '../config/app_colors.dart';

class GridTile extends StatelessWidget {
  final Widget? child;
  final bool isTarget;
  final bool isObstacle;
  final bool isHighlighted;

  const GridTile({
    super.key,
    this.child,
    this.isTarget = false,
    this.isObstacle = false,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    Color tileColor = AppColors.gridTile;

    if (isTarget) {
      tileColor = AppColors.target.withValues(
        alpha: 0.15,
      );
    }

    if (isObstacle) {
      tileColor = Colors.grey.withValues(
        alpha: 0.25,
      );
    }

    if (isHighlighted) {
      tileColor = AppColors.bluePlayer.withValues(
        alpha: 0.20,
      );
    }

    return AnimatedContainer(
      duration: const Duration(
        milliseconds: 200,
      ),
      decoration: BoxDecoration(
        color: tileColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: AppColors.gridBorder,
          width: 1.5,
        ),
      ),
      child: Center(
        child: child,
      ),
    );
  }
}