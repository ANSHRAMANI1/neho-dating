import 'dart:convert';

import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';

CompleteProfileResponseModel completeProfileResponseModelFromJson(String str) => CompleteProfileResponseModel.fromJson(json.decode(str));

String completeProfileResponseModelToJson(CompleteProfileResponseModel data) => json.encode(data.toJson());

class CompleteProfileResponseModel {
  String? message;
  bool? profileCompleted;
  UserDataModel? user;

  CompleteProfileResponseModel({
    this.message,
    this.profileCompleted,
    this.user,
  });

  factory CompleteProfileResponseModel.fromJson(Map<String, dynamic> json) => CompleteProfileResponseModel(
    message: json["message"],
    profileCompleted: json["profile_completed"],
    user: json["user"] == null ? null : UserDataModel.fromJson(json["user"]),
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "profile_completed": profileCompleted,
    "user": user?.toJson(),
  };
}