part of 'surahs_bloc.dart';

abstract class SurahsState extends Equatable {
  const SurahsState();

  @override
  List<Object?> get props => [];
}

class SurahsInitial extends SurahsState {
  const SurahsInitial();
}

class SurahsLoading extends SurahsState {
  const SurahsLoading();
}

class SurahsLoaded extends SurahsState {
  final List<SurahModel> allSurahs;
  final List<SurahModel> visibleSurahs;
  final String query;

  const SurahsLoaded({
    required this.allSurahs,
    required this.visibleSurahs,
    this.query = '',
  });

  @override
  List<Object?> get props => [allSurahs, visibleSurahs, query];
}

class SurahsError extends SurahsState {
  final String message;

  const SurahsError(this.message);

  @override
  List<Object?> get props => [message];
}
