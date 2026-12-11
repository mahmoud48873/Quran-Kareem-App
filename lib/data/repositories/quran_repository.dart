import 'package:dio/dio.dart';

import '../../core/constants/api_constants.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/dio_client.dart';
import '../models/surah_detail_model.dart';
import '../models/surah_model.dart';

/// The ONLY class that talks to the internet. Bloc/Cubit never use Dio directly.
class QuranRepository {
  final Dio _dio;

  QuranRepository({Dio? dio}) : _dio = dio ?? DioClient.instance;

  Future<List<SurahModel>> getSurahs() async {
    try {
      final response = await _dio.get(ApiConstants.surahsEndpoint);
      final body = response.data as Map<String, dynamic>;
      final list = body['data'] as List<dynamic>;
      return list
          .map((e) => SurahModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<SurahDetailModel> getSurah(int number) async {
    try {
      final response = await _dio.get(ApiConstants.surahEndpoint(number));
      final body = response.data as Map<String, dynamic>;
      return SurahDetailModel.fromJson(body['data'] as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}
