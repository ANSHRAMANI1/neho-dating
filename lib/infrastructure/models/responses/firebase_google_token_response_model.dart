// To parse this JSON data, do
//
//     final firebaseGoogleResponseModel = firebaseGoogleResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';

FirebaseGoogleResponseModel firebaseGoogleResponseModelFromJson(String str) => FirebaseGoogleResponseModel.fromJson(json.decode(str));

String firebaseGoogleResponseModelToJson(FirebaseGoogleResponseModel data) => json.encode(data.toJson());

class FirebaseGoogleResponseModel {
  String? accessToken;
  String? refreshToken;
  String? tokenType;
  UserDataModel? user;

  FirebaseGoogleResponseModel({
    this.accessToken,
    this.refreshToken,
    this.tokenType,
    this.user,
  });

  factory FirebaseGoogleResponseModel.fromJson(Map<String, dynamic> json) => FirebaseGoogleResponseModel(
    accessToken: json["access_token"],
    refreshToken: json["refresh_token"],
    tokenType: json["token_type"],
    user: json["user"] == null ? null : UserDataModel.fromJson(json["user"]),
  );

  Map<String, dynamic> toJson() => {
    "access_token": accessToken,
    "refresh_token": refreshToken,
    "token_type": tokenType,
    "user": user?.toJson(),
  };
}

