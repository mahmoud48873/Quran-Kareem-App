import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/arabic_utils.dart';
import '../../data/models/quran_page_model.dart';
import '../../data/models/surah_model.dart';
import 'ayah_number.dart';
import 'surah_header.dart';

/// Draws ONE page of the Mushaf: optional surah header, Bismillah, then the ayahs.
class QuranPageView extends StatelessWidget {
  final QuranPage page;
  final SurahModel surah;
  final double fontSize;
  final bool isFirstPage;

  const QuranPageView({
    super.key,
    required this.page,
    required this.surah,
    required this.fontSize,
    required this.isFirstPage,
  });

  bool get _showBismillah =>
      isFirstPage && surah.number != 1 && surah.number != 9;

  List<InlineSpan> _buildSpans() {
    final spans = <InlineSpan>[];
    for (final ayah in page.ayahs) {
      spans.add(TextSpan(text: '${ayah.text} '));
      spans.add(
        WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: AyahNumber(number: ayah.numberInSurah, size: fontSize * 1.3),
        ),
      );
      spans.add(const TextSpan(text: ' '));
    }
    return spans;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
        decoration: BoxDecoration(
          color: AppColors.pageBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.primary, width: 2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (isFirstPage) SurahHeader(surah: surah),
            if (_showBismillah)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  ArabicUtils.bismillah,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: AppTheme.quranFont,
                    fontSize: fontSize + 2,
                    color: AppColors.text,
                  ),
                ),
              ),
            Text.rich(
              TextSpan(children: _buildSpans()),
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontFamily: AppTheme.quranFont,
                fontSize: fontSize,
                height: 2.1,
                color: AppColors.text,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
