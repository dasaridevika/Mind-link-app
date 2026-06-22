import 'package:flutter/material.dart';

import '../config/app_colors.dart';

class ControlPanel extends StatelessWidget {
  final VoidCallback onUp;
  final VoidCallback onDown;
  final VoidCallback onLeft;
  final VoidCallback onRight;
  final VoidCallback onRestart;
  final VoidCallback? onUndo;

  const ControlPanel({
    super.key,
    required this.onUp,
    required this.onDown,
    required this.onLeft,
    required this.onRight,
    required this.onRestart,
    this.onUndo,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        // TOP ROW
        IconButton(
          onPressed: onUp,
          icon: const Icon(
            Icons.keyboard_arrow_up,
            size: 50,
          ),
          color: AppColors.bluePlayer,
        ),

        // MIDDLE ROW
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            IconButton(
              onPressed: onLeft,
              icon: const Icon(
                Icons.keyboard_arrow_left,
                size: 50,
              ),
              color: AppColors.bluePlayer,
            ),

            const SizedBox(width: 20),

            ElevatedButton.icon(
              onPressed: onRestart,
              icon: const Icon(Icons.refresh),
              label: const Text('Restart'),
            ),

            const SizedBox(width: 20),

            IconButton(
              onPressed: onRight,
              icon: const Icon(
                Icons.keyboard_arrow_right,
                size: 50,
              ),
              color: AppColors.bluePlayer,
            ),
          ],
        ),

        // BOTTOM ROW
        IconButton(
          onPressed: onDown,
          icon: const Icon(
            Icons.keyboard_arrow_down,
            size: 50,
          ),
          color: AppColors.bluePlayer,
        ),

        const SizedBox(height: 10),

        // UNDO BUTTON
        OutlinedButton.icon(
          onPressed: onUndo,
          icon: const Icon(Icons.undo),
          label: const Text('Undo'),
        ),
      ],
    );
  }
}