import 'package:dio/dio.dart';
import 'package:flutter_boilerplate/models/env/env_model.dart';
import 'package:flutter_boilerplate/modules/dio/interceptors/bad_network_error_interceptor.dart';
import 'package:flutter_boilerplate/modules/dio/interceptors/internal_server_error_interceptor.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

Dio initDioClient(
  EnvModel env,
  // DioTokenRefresh dioTokenRefresh,
) {
  final dio = Dio();

  dio.options.baseUrl = env.baseURL;

  dio.options.connectTimeout = const Duration(seconds: 10);
  dio.options.receiveTimeout = const Duration(seconds: 10);
  dio.options.headers['Accept'] = "application/json";
  dio.options.headers['Content-Type'] = "application/json";

  // dio.interceptors.add(dioTokenRefresh.fresh);
  dio.interceptors.add(BadNetworkErrorInterceptor());
  dio.interceptors.add(InternalServerErrorInterceptor());
  // dio.interceptors.add(ApiErrorInterceptor());
  // dio.interceptors.add(UnauthenticatedInterceptor());

  if (env.debug) {
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
      ),
    );
  }

  return dio;
}
