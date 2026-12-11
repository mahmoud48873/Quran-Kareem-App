part of 'surahs_bloc.dart';

abstract class SurahsEvent extends Equatable {
  const SurahsEvent();

  @override
  List<Object?> get props => [];
}

/// Fetch the 114 surahs from the API.
class LoadSurahs extends SurahsEvent {
  const LoadSurahs();
}

/// The user typed something in the search box.
class SearchSurahs extends SurahsEvent {
  final String query;

  const SearchSurahs(this.query);

  @override
  List<Object?> get props => [query];
}
