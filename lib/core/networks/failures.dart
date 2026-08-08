import 'package:dio/dio.dart';

class Failures {
  final String message;
  final int? status;

  Failures(this.message, [this.status]);

  @override

  String toString() {
    return 'Failure(statusCode: $status, message: $message)';
  }

  factory Failures.fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return Failures('⏳ Connection timeout');
      case DioExceptionType.receiveTimeout:
        return Failures('📥 Receive timeout');
      case DioExceptionType.sendTimeout:
        return Failures('📤 Send timeout');
      case DioExceptionType.badCertificate:
        return Failures('⚠️ Bad SSL Certificate');
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final data = error.response?.data;

        final serverMessage = data is Map<String, dynamic>
            ? (data['message']?.toString() ?? data['error']?.toString())
            : data?.toString();

        final message =
            serverMessage ??
            _handleHttpStatus(
              statusCode,
              error.response?.statusMessage ?? 'Unknown error',
            );

        return Failures(message, statusCode);

      case DioExceptionType.cancel:
        return Failures('❌ Request was cancelled');
      case DioExceptionType.connectionError:
        return Failures('🌐 Connection error occurred');
      case DioExceptionType.unknown:
        return Failures('Unexpected error: ${error.message}');
      default:
        return Failures('Something went wrong');
    }
  }

  static String _handleHttpStatus(int? statusCode, String defaultMessage) {
    switch (statusCode) {
      case 400:
        return 'Bad request (400)';
      case 401:
        return 'Unauthorized (401)';
      case 403:
        return 'Forbidden (403)';
      case 404:
        return 'Not found (404)';
      case 422:
        return 'Invalid data submitted (422)';
      case 500:
        return 'Internal server error (500)';
      case 503:
        return 'Service unavailable (503)';
      default:
        return defaultMessage;
    }
  }
}