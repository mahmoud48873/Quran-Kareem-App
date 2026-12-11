class ApiConstants {
  ApiConstants._();

  /// Free Quran API (no key / no login needed): https://alquran.cloud/api
  static const String baseUrl = 'https://api.alquran.cloud/v1';

  /// Arabic text of the Quran in the Uthmani script.
  static const String edition = 'quran-uthmani';

  /// GET /surah  ->  list of the 114 surahs.
  static const String surahsEndpoint = '/surah';

  /// GET /surah/{number}/quran-uthmani  ->  one surah with all its ayahs.
  static String surahEndpoint(int number) => '/surah/$number/$edition';
}
