import 'dart:convert';

import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';

UserDataResponseModel userDataResponseModelFromJson(String str) =>
    UserDataResponseModel.fromJson(json.decode(str));

String userDataResponseModelToJson(UserDataResponseModel data) =>
    json.encode(data.toJson());

class UserDataResponseModel {
  int? statusCode;
  String? message;
  UserDataModel? user;

  UserDataResponseModel({
    this.statusCode,
    this.message,
    this.user,
  });

  factory UserDataResponseModel.fromJson(Map<String, dynamic> json) =>
      UserDataResponseModel(
        statusCode: json["status_code"],
        message: json["message"],
        user: json["user"] == null ? null : UserDataModel.fromJson(json["user"]),
      );

  Map<String, dynamic> toJson() => {
    "status_code": statusCode,
    "message": message,
    "user": user?.toJson(),
  };
}