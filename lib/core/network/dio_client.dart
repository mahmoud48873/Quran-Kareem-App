import 'package:dio/dio.dart';

import '../constants/api_constants.dart';

/// One shared Dio object configured once (base url + timeouts).
class DioClient {
  DioClient._();

  static final Dio instance = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 20),
      responseType: ResponseType.json,
    ),
  );
}
