import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import 'surahs_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), _goToHome);
  }

  void _goToHome() {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const SurahsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.pageBackground,
                border: Border.all(color: AppColors.primaryDark, width: 3),
              ),
              child: const Icon(
                Icons.menu_book_rounded,
                size: 72,
                color: AppColors.primaryDark,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'القرآن الكريم',
              style: TextStyle(
                fontFamily: AppTheme.quranFont,
                fontSize: 42,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Al-Quran Al-Kareem',
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 32),
            const CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
