import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';

part 'api_response.g.dart';

@JsonSerializable(nullable: false)
class ApiResponse {
  dynamic statusCode;
  dynamic data;
  String? message;

  @JsonKey(ignore: true)
  Response? dioResponse;

  ApiResponse({this.statusCode, this.data, this.message});

  factory ApiResponse.fromJson(Map<String, dynamic> json) => _$ApiResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ApiResponseToJson(this);
}
