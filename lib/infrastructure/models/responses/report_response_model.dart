// To parse this JSON data, do
//
//     final reportResponseModel = reportResponseModelFromJson(jsonString);

import 'dart:convert';

ReportResponseModel reportResponseModelFromJson(String str) => ReportResponseModel.fromJson(json.decode(str));

String reportResponseModelToJson(ReportResponseModel data) => json.encode(data.toJson());

class ReportResponseModel {
  int? statusCode;
  bool? success;
  String? message;
  String? reportId;
  String? createdAt;

  ReportResponseModel({
    this.statusCode,
    this.success,
    this.message,
    this.reportId,
    this.createdAt,
  });

  factory ReportResponseModel.fromJson(Map<String, dynamic> json) => ReportResponseModel(
    statusCode: json["status_code"],
    success: json["success"],
    message: json["message"],
    reportId: json["report_id"],
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
    "status_code": statusCode,
    "success": success,
    "message": message,
    "report_id": reportId,
    "created_at": createdAt,
  };
}
