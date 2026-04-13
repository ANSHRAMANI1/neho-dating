import 'dart:convert';

RegistrationResponseModel registrationResponseModelFromJson(String str) => RegistrationResponseModel.fromJson(json.decode(str));

String registrationResponseModelToJson(RegistrationResponseModel data) => json.encode(data.toJson());

class RegistrationResponseModel {
  String? email;
  String? message;
  bool? otpSent;

  RegistrationResponseModel({
    this.email,
    this.message,
    this.otpSent,
  });

  factory RegistrationResponseModel.fromJson(Map<String, dynamic> json) => RegistrationResponseModel(
    email: json["email"],
    message: json["message"],
    otpSent: json["otp_sent"],
  );

  Map<String, dynamic> toJson() => {
    "email": email,
    "message": message,
    "otp_sent": otpSent,
  };
}