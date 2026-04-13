

import 'dart:convert';

PostContactReportResponseModel postContactReportResponseModelFromJson(String str) => PostContactReportResponseModel.fromJson(json.decode(str));

String postContactReportResponseModelToJson(PostContactReportResponseModel data) => json.encode(data.toJson());

class PostContactReportResponseModel {
  int? statusCode;
  bool? success;
  String? message;
  String? ticketId;
  String? email;

  PostContactReportResponseModel({
    this.statusCode,
    this.success,
    this.message,
    this.ticketId,
    this.email,
  });

  factory PostContactReportResponseModel.fromJson(Map<String, dynamic> json) => PostContactReportResponseModel(
    statusCode: json["status_code"],
    success: json["success"],
    message: json["message"],
    ticketId: json["ticket_id"],
    email: json["email"],
  );

  Map<String, dynamic> toJson() => {
    "status_code": statusCode,
    "success": success,
    "message": message,
    "ticket_id": ticketId,
    "email": email,
  };
}
