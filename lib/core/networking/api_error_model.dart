import 'package:json_annotation/json_annotation.dart';
part 'api_error_model.g.dart';

@JsonSerializable()
class ApiErrorModel {
  final String? name;
  @JsonKey(name: 'httpCode')
  final int? code;
  final String? message;
  final String? data;

  ApiErrorModel({this.name, this.code, this.message, this.data});

  factory ApiErrorModel.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorModelFromJson(json);

  Map<String, dynamic> toJson() => _$ApiErrorModelToJson(this);

  /// Returns a String containing all the error messages
  String getAllErrorMessages() {
    return message ?? "Unknown Error occurred";
  }
}
