import 'package:dio/dio.dart';

class BadNetworkException extends DioException implements Exception {
  BadNetworkException({required super.requestOptions});
}

class InternalServerException extends DioException implements Exception {
  InternalServerException({required super.requestOptions});
}

class UnauthenticatedException extends DioException implements Exception {
  UnauthenticatedException({required super.requestOptions});
}
