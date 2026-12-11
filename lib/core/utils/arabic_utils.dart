class ArabicUtils {
  ArabicUtils._();

  /// Tashkeel (harakat) and small Quranic marks.
  static final RegExp _marks =
      RegExp(r'[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED]');

  static const String bismillah = 'بِسْمِ ٱللَّهِ ٱلرَّحْمَـٰنِ ٱلرَّحِيمِ';

  static String removeMarks(String text) => text.replaceAll(_marks, '');

  /// Makes Arabic text easy to compare (used by the search box).
  static String normalize(String text) {
    return removeMarks(text)
        .replaceAll('ٱ', 'ا')
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ى', 'ي')
        .replaceAll('ة', 'ه')
        .toLowerCase()
        .trim();
  }

  /// 12 -> ١٢
  static String toArabicDigits(int number) {
    const digits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    return number.toString().split('').map((d) => digits[int.parse(d)]).join();
  }

  /// The API puts the Bismillah at the beginning of the first ayah of every
  /// surah (except Al-Fatiha and At-Tawba). We remove those 4 words and show
  /// the Bismillah as a separate header instead.
  static String removeBismillah(String text) {
    final words = text.trim().split(RegExp(r'\s+'));
    if (words.length > 4 && removeMarks(words.first) == 'بسم') {
      return words.sublist(4).join(' ');
    }
    return text;
  }
}
