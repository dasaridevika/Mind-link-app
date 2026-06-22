import 'package:flutter/material.dart';

import '../config/app_colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() =>
      _SettingsScreenState();
}

class _SettingsScreenState
    extends State<SettingsScreen> {

  bool soundEnabled = true;
  bool musicEnabled = true;
  bool vibrationEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/images/mind_link_app_logo.png',
              height: 28,
            ),
            const SizedBox(width: 8),
            const Text('Settings'),
          ],
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          // Logo
          Center(
            child: Image.asset(
              'assets/images/mind_link_app_logo.png',
              height: 100,
            ),
          ),

          const SizedBox(height: 20),

          // Sound
          Card(
            child: SwitchListTile(
              title: const Text(
                'Sound Effects',
              ),
              subtitle: const Text(
                'Enable game sounds',
              ),
              activeColor:
                  AppColors.bluePlayer,
              value: soundEnabled,
              onChanged: (value) {
                setState(() {
                  soundEnabled = value;
                });
              },
            ),
          ),

          const SizedBox(height: 12),

          // Music
          Card(
            child: SwitchListTile(
              title: const Text(
                'Background Music',
              ),
              subtitle: const Text(
                'Enable game music',
              ),
              activeColor:
                  AppColors.pinkPlayer,
              value: musicEnabled,
              onChanged: (value) {
                setState(() {
                  musicEnabled = value;
                });
              },
            ),
          ),

          const SizedBox(height: 12),

          // Vibration
          Card(
            child: SwitchListTile(
              title: const Text(
                'Vibration',
              ),
              subtitle: const Text(
                'Enable haptic feedback',
              ),
              activeColor:
                  AppColors.goldAccent,
              value: vibrationEnabled,
              onChanged: (value) {
                setState(() {
                  vibrationEnabled = value;
                });
              },
            ),
          ),

          const SizedBox(height: 25),

          Text(
            'Game Information',
            style: Theme.of(context)
                .textTheme
                .headlineMedium,
          ),

          const SizedBox(height: 15),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.info_outline,
                color: AppColors.goldAccent,
              ),
              title: const Text(
                'Version',
              ),
              subtitle: const Text(
                '1.0.0',
              ),
            ),
          ),

          const SizedBox(height: 12),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.psychology,
                color: AppColors.bluePlayer,
              ),
              title: const Text(
                'About Mind Link',
              ),
              subtitle: const Text(
                'A puzzle game where two minds move as one.',
              ),
            ),
          ),

          const SizedBox(height: 25),

          ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context)
                  .showSnackBar(
                const SnackBar(
                  content: Text(
                    'Settings Saved',
                  ),
                ),
              );
            },
            icon: const Icon(
              Icons.save,
            ),
            label: const Text(
              'SAVE SETTINGS',
            ),
          ),
        ],
      ),
    );
  }
}