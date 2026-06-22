import 'dart:async';

import 'package:flutter/material.dart';

import '../config/app_colors.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Timer(
      const Duration(seconds: 3),
      () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const HomeScreen(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: Center(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [

            // Logo
            Image.asset(
              'assets/images/mind_link_app_logo.png',
              width: 180,
              height: 180,
            ),

            const SizedBox(height: 25),

            Text(
              'MIND LINK',
              style: Theme.of(context)
                  .textTheme
                  .headlineLarge
                  ?.copyWith(
                    color: Colors.white,
                    letterSpacing: 3,
                  ),
            ),

            const SizedBox(height: 10),

            Text(
              'Think Together. Move Opposite.',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(
                    color:
                        AppColors.secondaryText,
                  ),
            ),

            const SizedBox(height: 40),

            const CircularProgressIndicator(
              color: AppColors.goldAccent,
            ),
          ],
        ),
      ),
    );
  }
}