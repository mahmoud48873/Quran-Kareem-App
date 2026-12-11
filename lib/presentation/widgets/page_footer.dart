import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/arabic_utils.dart';

/// Bottom bar of the reader: previous / page info / next.
class PageFooter extends StatelessWidget {
  final int mushafPage;
  final int juz;
  final int currentIndex;
  final int totalPages;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  const PageFooter({
    super.key,
    required this.mushafPage,
    required this.juz,
    required this.currentIndex,
    required this.totalPages,
    required this.onPrevious,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primary,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                tooltip: 'الصفحة السابقة',
                onPressed: onPrevious,
                color: Colors.white,
                disabledColor: Colors.white38,
                icon: const Icon(Icons.navigate_before, size: 32),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'صفحة ${ArabicUtils.toArabicDigits(mushafPage)}  •  '
                    'الجزء ${ArabicUtils.toArabicDigits(juz)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  Text(
                    '${ArabicUtils.toArabicDigits(currentIndex + 1)} / '
                    '${ArabicUtils.toArabicDigits(totalPages)}',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
              IconButton(
                tooltip: 'الصفحة التالية',
                onPressed: onNext,
                color: Colors.white,
                disabledColor: Colors.white38,
                icon: const Icon(Icons.navigate_next, size: 32),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
