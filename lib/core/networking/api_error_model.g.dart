// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_error_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiErrorModel _$ApiErrorModelFromJson(Map<String, dynamic> json) =>
    ApiErrorModel(
      name: json['name'] as String?,
      code: (json['httpCode'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: json['data'] as String?,
    );

Map<String, dynamic> _$ApiErrorModelToJson(ApiErrorModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'httpCode': instance.code,
      'message': instance.message,
      'data': instance.data,
    };
