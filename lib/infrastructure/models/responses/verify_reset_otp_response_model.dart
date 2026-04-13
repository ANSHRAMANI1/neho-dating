import 'dart:convert';

VerifyOtpResponseModel verifyOtpResponseModelFromJson(String str) => VerifyOtpResponseModel.fromJson(json.decode(str));

String verifyOtpResponseModelToJson(VerifyOtpResponseModel data) => json.encode(data.toJson());

class VerifyOtpResponseModel {
  String? email;
  String? message;
  String? resetToken;

  VerifyOtpResponseModel({
    this.email,
    this.message,
    this.resetToken,
  });

  factory VerifyOtpResponseModel.fromJson(Map<String, dynamic> json) => VerifyOtpResponseModel(
    email: json["email"],
    message: json["message"],
    resetToken: json["reset_token"],
  );

  Map<String, dynamic> toJson() => {
    "email": email,
    "message": message,
    "reset_token": resetToken,
  };
}