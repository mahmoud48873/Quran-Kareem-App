import 'package:flutter_test/flutter_test.dart';
import 'package:quran_app/data/models/surah_detail_model.dart';

void main() {
  final json = <String, dynamic>{
    'number': 2,
    'name': 'سورة البقرة',
    'englishName': 'Al-Baqarah',
    'englishNameTranslation': 'The Cow',
    'numberOfAyahs': 3,
    'revelationType': 'Medinan',
    'ayahs': [
      {
        'number': 8,
        'text': 'بسم الله الرحمن الرحيم الم',
        'numberInSurah': 1,
        'juz': 1,
        'page': 2,
      },
      {
        'number': 9,
        'text': 'ذلك الكتاب',
        'numberInSurah': 2,
        'juz': 1,
        'page': 2,
      },
      {
        'number': 10,
        'text': 'الذين يؤمنون',
        'numberInSurah': 3,
        'juz': 1,
        'page': 3,
      },
    ],
  };

  group('SurahDetailModel', () {
    test('removes the Bismillah glued to the first ayah', () {
      final surah = SurahDetailModel.fromJson(json);
      expect(surah.ayahs.first.text, 'الم');
    });

    test('groups the ayahs by Mushaf page', () {
      final surah = SurahDetailModel.fromJson(json);
      expect(surah.pages.length, 2);
      expect(surah.pages.first.ayahs.length, 2);
    });
  });
}
