import 'package:bloc/bloc.dart';
import 'package:flutter_boilerplate/repositories/auth_repository.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'auth_cubit.freezed.dart';
part 'auth_state.dart';

@lazySingleton
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._authRepository) : super(const AuthState.loading());

  final AuthRepository _authRepository;

  Future<void> login({
    required String username,
    required String password,
  }) async {
    emit(const AuthState.loading());

    print(username);

    final response = await _authRepository.login(
      username: username,
      password: password,
    );

    response.pick(
      //  onError: (alert) => emit(AuthState.failed(alert: alert)),
      onData: (auth) async => emit(AuthState.unauthenticated()),
    );
  }
}
