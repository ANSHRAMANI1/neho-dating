import 'dart:convert';

ResendOtpResponseModel resendOtpResponseModelFromJson(String str) => ResendOtpResponseModel.fromJson(json.decode(str));

String resendOtpResponseModelToJson(ResendOtpResponseModel data) => json.encode(data.toJson());

class ResendOtpResponseModel {
  String? email;
  int? expiresInSeconds;
  String? message;

  ResendOtpResponseModel({
    this.email,
    this.expiresInSeconds,
    this.message,
  });

  factory ResendOtpResponseModel.fromJson(Map<String, dynamic> json) => ResendOtpResponseModel(
    email: json["email"],
    expiresInSeconds: json["expires_in_seconds"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "email": email,
    "expires_in_seconds": expiresInSeconds,
    "message": message,
  };
}
