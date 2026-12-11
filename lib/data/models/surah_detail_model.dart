import 'package:equatable/equatable.dart';

import '../../core/utils/arabic_utils.dart';
import 'ayah_model.dart';
import 'quran_page_model.dart';
import 'surah_model.dart';

/// A surah with all its ayahs, already split into Mushaf pages.
class SurahDetailModel extends Equatable {
  final SurahModel info;
  final List<AyahModel> ayahs;
  final List<QuranPage> pages;

  const SurahDetailModel({
    required this.info,
    required this.ayahs,
    required this.pages,
  });

  factory SurahDetailModel.fromJson(Map<String, dynamic> json) {
    final info = SurahModel.fromJson(json);

    final rawAyahs = (json['ayahs'] as List<dynamic>)
        .map((e) => AyahModel.fromJson(e as Map<String, dynamic>))
        .toList();

    // Al-Fatiha (1) has the Bismillah as a real ayah, At-Tawba (9) has none.
    final hasSeparateBismillah = info.number != 1 && info.number != 9;

    final ayahs = rawAyahs.map((ayah) {
      if (hasSeparateBismillah && ayah.numberInSurah == 1) {
        return ayah.copyWith(text: ArabicUtils.removeBismillah(ayah.text));
      }
      return ayah;
    }).toList();

    return SurahDetailModel(
      info: info,
      ayahs: ayahs,
      pages: _groupByPage(ayahs),
    );
  }

  /// Groups the ayahs by the "page" field that comes from the API.
  static List<QuranPage> _groupByPage(List<AyahModel> ayahs) {
    final Map<int, List<AyahModel>> grouped = {};
    for (final ayah in ayahs) {
      grouped.putIfAbsent(ayah.page, () => []).add(ayah);
    }
    return grouped.entries
        .map((entry) => QuranPage(number: entry.key, ayahs: entry.value))
        .toList();
  }

  @override
  List<Object?> get props => [info, ayahs, pages];
}
