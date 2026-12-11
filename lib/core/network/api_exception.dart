import 'package:dio/dio.dart';

/// Converts ugly Dio errors into a short Arabic message for the user.
class ApiException implements Exception {
  final String message;

  const ApiException(this.message);

  factory ApiException.fromDio(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiException('انتهت مهلة الاتصال، حاول مرة أخرى');
      case DioExceptionType.connectionError:
        return const ApiException('لا يوجد اتصال بالإنترنت');
      case DioExceptionType.badResponse:
        return ApiException('خطأ من السيرفر (${error.response?.statusCode})');
      default:
        return const ApiException('حدث خطأ غير متوقع');
    }
  }

  @override
  String toString() => message;
}
