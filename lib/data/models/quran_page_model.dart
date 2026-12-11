import 'package:equatable/equatable.dart';

import 'ayah_model.dart';

/// One page of the Mushaf = the ayahs of the surah that sit on that page.
class QuranPage extends Equatable {
  final int number;
  final List<AyahModel> ayahs;

  const QuranPage({required this.number, required this.ayahs});

  int get juz => ayahs.first.juz;

  @override
  List<Object?> get props => [number, ayahs];
}
