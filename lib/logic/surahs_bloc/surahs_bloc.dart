import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/network/api_exception.dart';
import '../../core/utils/arabic_utils.dart';
import '../../data/models/surah_model.dart';
import '../../data/repositories/quran_repository.dart';

part 'surahs_event.dart';
part 'surahs_state.dart';

class SurahsBloc extends Bloc<SurahsEvent, SurahsState> {
  final QuranRepository repository;

  SurahsBloc({required this.repository}) : super(const SurahsInitial()) {
    on<LoadSurahs>(_onLoadSurahs);
    on<SearchSurahs>(_onSearchSurahs);
  }

  Future<void> _onLoadSurahs(
    LoadSurahs event,
    Emitter<SurahsState> emit,
  ) async {
    emit(const SurahsLoading());
    try {
      final surahs = await repository.getSurahs();
      emit(SurahsLoaded(allSurahs: surahs, visibleSurahs: surahs));
    } on ApiException catch (e) {
      emit(SurahsError(e.message));
    } catch (_) {
      emit(const SurahsError('حدث خطأ غير متوقع أثناء تحميل السور'));
    }
  }

  void _onSearchSurahs(SearchSurahs event, Emitter<SurahsState> emit) {
    final current = state;
    if (current is! SurahsLoaded) return;

    final query = ArabicUtils.normalize(event.query);

    final filtered = query.isEmpty
        ? current.allSurahs
        : current.allSurahs.where((surah) {
            return ArabicUtils.normalize(surah.name).contains(query) ||
                surah.englishName.toLowerCase().contains(query) ||
                surah.number.toString() == query;
          }).toList();

    emit(SurahsLoaded(
      allSurahs: current.allSurahs,
      visibleSurahs: filtered,
      query: event.query,
    ));
  }
}
