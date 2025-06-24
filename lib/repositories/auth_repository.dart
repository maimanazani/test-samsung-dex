import 'package:data_channel/data_channel.dart';
import 'package:dio/dio.dart';
import 'package:flutter_boilerplate/models/user/user_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AuthRepository {
  AuthRepository(this._dioClient);

  final Dio _dioClient;

  Future<DC<DioException, UserModel>> login({
    required String username,
    required String password,
  }) async {
    // final response = await _dioClient.post(
    //   '/api/v1/restaurant-users/login',
    //   data: {
    //     "restaurant_user": {"email": username, "password": password}
    //   },
    // );
    return DC.data(UserModel.fromJson({}));
  }
}
