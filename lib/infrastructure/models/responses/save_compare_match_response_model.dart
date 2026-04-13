
import 'dart:convert';

SaveCompareMatchResponseModel saveCompareMatchResponseModelFromJson(String str) => SaveCompareMatchResponseModel.fromJson(json.decode(str));

String saveCompareMatchResponseModelToJson(SaveCompareMatchResponseModel data) => json.encode(data.toJson());

class SaveCompareMatchResponseModel {
  int? statusCode;
  String? message;
  String? compareId;
  String? createdAt;

  SaveCompareMatchResponseModel({
    this.statusCode,
    this.message,
    this.compareId,
    this.createdAt,
  });

  factory SaveCompareMatchResponseModel.fromJson(Map<String, dynamic> json) => SaveCompareMatchResponseModel(
    statusCode: json["status_code"],
    message: json["message"],
    compareId: json["compare_id"],
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
    "status_code": statusCode,
    "message": message,
    "compare_id": compareId,
    "created_at": createdAt,
  };
}
