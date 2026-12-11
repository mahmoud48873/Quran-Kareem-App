import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/arabic_utils.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/surah_model.dart';

/// The golden banner shown at the top of the first page of every surah.
class SurahHeader extends StatelessWidget {
  final SurahModel surah;

  const SurahHeader({super.key, required this.surah});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            surah.name,
            style: const TextStyle(
              fontFamily: AppTheme.quranFont,
              fontSize: 28,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '${surah.revelationArabic}  •  '
            '${ArabicUtils.toArabicDigits(surah.numberOfAyahs)} آية',
            style: const TextStyle(fontSize: 14, color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
