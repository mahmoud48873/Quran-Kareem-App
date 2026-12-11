import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/network/api_exception.dart';
import '../../data/models/surah_detail_model.dart';
import '../../data/repositories/quran_repository.dart';

part 'reader_state.dart';

/// Cubit = a simpler Bloc: no events, we just call methods and emit states.
class ReaderCubit extends Cubit<ReaderState> {
  final QuranRepository repository;

  ReaderCubit({required this.repository}) : super(const ReaderInitial());

  static const double _minFont = 18;
  static const double _maxFont = 40;
  double _fontSize = 26;

  Future<void> loadSurah(int number) async {
    emit(const ReaderLoading());
    try {
      final surah = await repository.getSurah(number);
      emit(ReaderLoaded(surah: surah, fontSize: _fontSize));
    } on ApiException catch (e) {
      emit(ReaderError(e.message));
    } catch (_) {
      emit(const ReaderError('حدث خطأ غير متوقع أثناء تحميل السورة'));
    }
  }

  void increaseFont() => _changeFont(_fontSize + 2);

  void decreaseFont() => _changeFont(_fontSize - 2);

  void _changeFont(double newSize) {
    final current = state;
    if (current is! ReaderLoaded) return;
    _fontSize = newSize.clamp(_minFont, _maxFont).toDouble();
    emit(current.copyWith(fontSize: _fontSize));
  }
}
