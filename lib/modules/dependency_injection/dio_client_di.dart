import 'package:dio/dio.dart';
import 'package:flutter_boilerplate/models/env/env_model.dart';
import 'package:flutter_boilerplate/modules/dio/dio_client.dart';
import 'package:injectable/injectable.dart';

@module
abstract class DioInjection {
  Dio dio(EnvModel env) => initDioClient(env);
}
