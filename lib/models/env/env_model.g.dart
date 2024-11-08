// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'env_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EnvModelImpl _$$EnvModelImplFromJson(Map<String, dynamic> json) =>
    _$EnvModelImpl(
      env: json['env'] as String,
      debug: json['debug'] as bool,
      baseURL: json['baseURL'] as String,
    );

Map<String, dynamic> _$$EnvModelImplToJson(_$EnvModelImpl instance) =>
    <String, dynamic>{
      'env': instance.env,
      'debug': instance.debug,
      'baseURL': instance.baseURL,
    };
