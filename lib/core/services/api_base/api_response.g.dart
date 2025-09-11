// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiResponse _$ApiResponseFromJson(Map<String, dynamic> json) => ApiResponse(
  statusCode: json['statusCode'],
  data: json['data'],
  message: json['message'] as String?,
);

Map<String, dynamic> _$ApiResponseToJson(ApiResponse instance) => <String, dynamic>{
  'statusCode': instance.statusCode,
  'data': instance.data,
  'message': instance.message,
};
