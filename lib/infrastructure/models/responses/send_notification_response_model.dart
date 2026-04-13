// To parse this JSON data, do
//
//     final sendNotificationResponseModel = sendNotificationResponseModelFromJson(jsonString);

import 'dart:convert';

SendNotificationResponseModel sendNotificationResponseModelFromJson(String str) => SendNotificationResponseModel.fromJson(json.decode(str));

String sendNotificationResponseModelToJson(SendNotificationResponseModel data) => json.encode(data.toJson());

class SendNotificationResponseModel {
  bool? success;
  int? successCount;
  int? failureCount;
  int? totalCount;
  String? message;
  List<String>? failedTokens;

  SendNotificationResponseModel({
    this.success,
    this.successCount,
    this.failureCount,
    this.totalCount,
    this.message,
    this.failedTokens,
  });

  factory SendNotificationResponseModel.fromJson(Map<String, dynamic> json) => SendNotificationResponseModel(
    success: json["success"],
    successCount: json["success_count"],
    failureCount: json["failure_count"],
    totalCount: json["total_count"],
    message: json["message"],
    failedTokens: json["failed_tokens"] == null ? [] : List<String>.from(json["failed_tokens"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "success_count": successCount,
    "failure_count": failureCount,
    "total_count": totalCount,
    "message": message,
    "failed_tokens": failedTokens == null ? [] : List<dynamic>.from(failedTokens!.map((x) => x)),
  };
}
