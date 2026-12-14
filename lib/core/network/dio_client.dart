import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/network/api_constants.dart';
import 'package:flutter/foundation.dart';

abstract class DioClient {
  static final Dio instance = _create();

  static Dio _create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );

    if (kDebugMode) {
      dio.interceptors.add(
        LogInterceptor(requestHeader: false, responseHeader: false),
      );
    }

    return dio;
  }
}
