// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart'
    as _i161;

import '../../blocs/auth/auth_cubit.dart' as _i145;
import '../../models/env/env_model.dart' as _i509;
import '../../repositories/auth_repository.dart' as _i937;
import '../../utils/router/app_router.dart' as _i462;
import 'dio_client_di.dart' as _i249;
import 'network_info.dart' as _i309;
import 'router_di.dart' as _i863;
import 'secure_storage_di.dart' as _i114;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final networkInfoInjection = _$NetworkInfoInjection();
    final routerInjection = _$RouterInjection();
    final secureStorageInjection = _$SecureStorageInjection();
    final dioInjection = _$DioInjection();
    gh.factory<_i161.InternetConnection>(
      () => networkInfoInjection.networkInfo,
    );
    gh.factory<_i462.AppRouter>(() => routerInjection.router());
    gh.factory<_i558.FlutterSecureStorage>(
      () => secureStorageInjection.storage(),
    );
    await gh.singletonAsync<_i509.EnvModel>(
      () => _i509.EnvModel.create(),
      preResolve: true,
    );
    gh.factory<_i361.Dio>(() => dioInjection.dio(gh<_i509.EnvModel>()));
    gh.lazySingleton<_i937.AuthRepository>(
      () => _i937.AuthRepository(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i145.AuthCubit>(
      () => _i145.AuthCubit(gh<_i937.AuthRepository>()),
    );
    return this;
  }
}

class _$NetworkInfoInjection extends _i309.NetworkInfoInjection {}

class _$RouterInjection extends _i863.RouterInjection {}

class _$SecureStorageInjection extends _i114.SecureStorageInjection {}

class _$DioInjection extends _i249.DioInjection {}
