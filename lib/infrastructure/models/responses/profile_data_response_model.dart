import 'dart:convert';

import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';

ProfileDataResponseModel profileDataResponseModelFromJson(String str) => ProfileDataResponseModel.fromJson(json.decode(str));

String profileDataResponseModelToJson(ProfileDataResponseModel data) => json.encode(data.toJson());

class ProfileDataResponseModel {
  int? statusCode;
  String? message;
  UserDataModel? user;
  AppConfiguration? appConfiguration;

  ProfileDataResponseModel({
    this.statusCode,
    this.message,
    this.user,
    this.appConfiguration,
  });

  factory ProfileDataResponseModel.fromJson(Map<String, dynamic> json) => ProfileDataResponseModel(
    statusCode: json["status_code"],
    message: json["message"],
    user: json["user"] == null ? null : UserDataModel.fromJson(json["user"]),
    appConfiguration: json["app_configuration"] == null ? null : AppConfiguration.fromJson(json["app_configuration"]),
  );

  Map<String, dynamic> toJson() => {
    "status_code": statusCode,
    "message": message,
    "user": user?.toJson(),
    "app_configuration": appConfiguration?.toJson(),
  };
}

class AppConfiguration {
  String? appCurrentVersion;
  String? lastSupportedVersion;
  bool? maintenance;
  String? maintenanceMessage;

  AppConfiguration({
    this.appCurrentVersion,
    this.lastSupportedVersion,
    this.maintenance,
    this.maintenanceMessage,
  });

  factory AppConfiguration.fromJson(Map<String, dynamic> json) => AppConfiguration(
    appCurrentVersion: json["app_current_version"],
    lastSupportedVersion: json["last_supported_version"],
    maintenance: json["maintenance"],
    maintenanceMessage: json["maintenance_message"],
  );

  Map<String, dynamic> toJson() => {
    "app_current_version": appCurrentVersion,
    "last_supported_version": lastSupportedVersion,
    "maintenance": maintenance,
    "maintenance_message": maintenanceMessage,
  };
}
