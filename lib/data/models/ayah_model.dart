import 'package:equatable/equatable.dart';

class AyahModel extends Equatable {
  final int number;
  final String text;
  final int numberInSurah;
  final int juz;
  final int page;

  const AyahModel({
    required this.number,
    required this.text,
    required this.numberInSurah,
    required this.juz,
    required this.page,
  });

  factory AyahModel.fromJson(Map<String, dynamic> json) {
    return AyahModel(
      number: json['number'] as int,
      text: json['text'] as String,
      numberInSurah: json['numberInSurah'] as int,
      juz: json['juz'] as int,
      page: json['page'] as int,
    );
  }

  AyahModel copyWith({String? text}) {
    return AyahModel(
      number: number,
      text: text ?? this.text,
      numberInSurah: numberInSurah,
      juz: juz,
      page: page,
    );
  }

  @override
  List<Object?> get props => [number, text, numberInSurah, juz, page];
}
