part of 'reader_cubit.dart';

abstract class ReaderState extends Equatable {
  const ReaderState();

  @override
  List<Object?> get props => [];
}

class ReaderInitial extends ReaderState {
  const ReaderInitial();
}

class ReaderLoading extends ReaderState {
  const ReaderLoading();
}

class ReaderLoaded extends ReaderState {
  final SurahDetailModel surah;
  final double fontSize;

  const ReaderLoaded({required this.surah, required this.fontSize});

  ReaderLoaded copyWith({double? fontSize}) {
    return ReaderLoaded(surah: surah, fontSize: fontSize ?? this.fontSize);
  }

  @override
  List<Object?> get props => [surah, fontSize];
}

class ReaderError extends ReaderState {
  final String message;

  const ReaderError(this.message);

  @override
  List<Object?> get props => [message];
}
