import 'dart:convert';
import 'dart:developer' as dev;
import 'package:dio/dio.dart';
import '../routes/app_router.dart'; 
import '../routes/app_routes.dart'; 
import '../utils/storage/secure_storage.dart';
import 'api_constants.dart';

class DioFactory {
  DioFactory._();

  static Future<Dio> getDio() async {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        // validateStatus: (_) => true,
      ),
    );

    dio.interceptors.add(_authInterceptor());
    dio.interceptors.add(_unauthorizedInterceptor()); 
    dio.interceptors.add(_loggerInterceptor());

    return dio;
  }

  //──────────────────────────────────────────────────────────────
  // Auth
  //──────────────────────────────────────────────────────────────

  static InterceptorsWrapper _authInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await SecureStorage.getToken();
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
    );
  }

  static Future<bool> isLoggedIn() async {
    // SecureStorage.clearAll();
    final token = await SecureStorage.getToken();
    return token != null && token.isNotEmpty;
  }

  //──────────────────────────────────────────────────────────────
  // Unauthorized handler (NEW)
  //──────────────────────────────────────────────────────────────

  static InterceptorsWrapper _unauthorizedInterceptor() {
    return InterceptorsWrapper(
      onError: (error, handler) async {
        final statusCode = error.response?.statusCode;

        if (statusCode == 401) {
          final token = await SecureStorage.getToken();

          if (token == null || token.isEmpty || statusCode == 401) {
            await SecureStorage.deleteToken();

            final currentLocation =
                AppRouter.router.routerDelegate.currentConfiguration.uri.toString();

            if (currentLocation != AppRoutes.login) {
              AppRouter.router.go(AppRoutes.login);
            }
          }
        }

        handler.next(error);
      },
    );
  }

  //──────────────────────────────────────────────────────────────
  // Logger
  //──────────────────────────────────────────────────────────────

  static InterceptorsWrapper _loggerInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) async {
        final buffer = StringBuffer()
          ..writeln('🟡═══════════════════════════════════════════════')
          ..writeln('🚀 REQUEST')
          ..writeln('═══════════════════════════════════════════════')
          ..writeln('URL      : ${options.uri}')
          ..writeln('METHOD   : ${options.method}')
          ..writeln('HEADERS  : ${options.headers}')
          ..writeln('QUERY    : ${options.queryParameters}');

        if (options.data != null) {
          if (options.data is FormData) {
            final form = options.data as FormData;
            for (final field in form.fields) {
              buffer.writeln('FIELD    : ${field.key} = ${field.value}');
            }
            for (final file in form.files) {
              buffer.writeln('FILE     : ${file.key} -> ${file.value.filename}');
            }
          } else {
            try {
              buffer.writeln(const JsonEncoder.withIndent('  ').convert(options.data));
            } catch (_) {
              buffer.writeln(options.data.toString());
            }
          }
        }

        buffer.writeln('═══════════════════════════════════════════════');
        dev.log(buffer.toString(), name: 'DIO');
        handler.next(options);
      },

      onResponse: (response, handler) {
        final buffer = StringBuffer()
          ..writeln('🟢═══════════════════════════════════════════════')
          ..writeln('✅ RESPONSE')
          ..writeln('═══════════════════════════════════════════════')
          ..writeln('STATUS   : ${response.statusCode}')
          ..writeln('URL      : ${response.requestOptions.uri}');

        try {
          buffer.writeln(const JsonEncoder.withIndent('  ').convert(response.data));
        } catch (_) {
          buffer.writeln(response.data.toString());
        }

        buffer.writeln('═══════════════════════════════════════════════');
        dev.log(buffer.toString(), name: 'DIO');
        handler.next(response);
      },

      onError: (error, handler) {
        final buffer = StringBuffer()
          ..writeln('🔴═══════════════════════════════════════════════')
          ..writeln('❌ ERROR')
          ..writeln('═══════════════════════════════════════════════')
          ..writeln('STATUS   : ${error.response?.statusCode}')
          ..writeln('URL      : ${error.requestOptions.uri}')
          ..writeln('MESSAGE  : ${error.message}');

        if (error.response?.data != null) {
          try {
            buffer.writeln(
              const JsonEncoder.withIndent('  ').convert(error.response!.data),
            );
          } catch (_) {
            buffer.writeln(error.response!.data.toString());
          }
        }

        buffer.writeln('═══════════════════════════════════════════════');
        dev.log(buffer.toString(), name: 'DIO', error: error);
        handler.next(error);
      },
    );
  }
}