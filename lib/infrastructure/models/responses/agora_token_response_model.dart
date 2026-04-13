// To parse this JSON data, do
//
//     final agoraTokenResponseModel = agoraTokenResponseModelFromJson(jsonString);

import 'dart:convert';

AgoraTokenResponseModel agoraTokenResponseModelFromJson(String str) => AgoraTokenResponseModel.fromJson(json.decode(str));

String agoraTokenResponseModelToJson(AgoraTokenResponseModel data) => json.encode(data.toJson());

class AgoraTokenResponseModel {
  int? statusCode;
  String? message;
  Data? data;

  AgoraTokenResponseModel({
    this.statusCode,
    this.message,
    this.data,
  });

  factory AgoraTokenResponseModel.fromJson(Map<String, dynamic> json) => AgoraTokenResponseModel(
    statusCode: json["status_code"],
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status_code": statusCode,
    "message": message,
    "data": data?.toJson(),
  };
}

class Data {
  String? channelName;
  String? token;
  int? uid;
  String? callType;
  int? expiresAt;
  int? expirationTimeSeconds;
  String? currentUserId;
  String? matchedUserId;
  List<String>? fcmTokens;

  Data({
    this.channelName,
    this.token,
    this.uid,
    this.callType,
    this.expiresAt,
    this.expirationTimeSeconds,
    this.currentUserId,
    this.matchedUserId,
    this.fcmTokens,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    channelName: json["channel_name"],
    token: json["token"],
    uid: json["uid"],
    callType: json["call_type"],
    expiresAt: json["expires_at"],
    expirationTimeSeconds: json["expiration_time_seconds"],
    currentUserId: json["current_user_id"],
    matchedUserId: json["matched_user_id"],
    fcmTokens: json["fcm_tokens"] == null ? [] : List<String>.from(json["fcm_tokens"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "channel_name": channelName,
    "token": token,
    "uid": uid,
    "call_type": callType,
    "expires_at": expiresAt,
    "expiration_time_seconds": expirationTimeSeconds,
    "current_user_id": currentUserId,
    "matched_user_id": matchedUserId,
    "fcm_tokens": fcmTokens == null ? [] : List<dynamic>.from(fcmTokens!.map((x) => x)),
  };
}
