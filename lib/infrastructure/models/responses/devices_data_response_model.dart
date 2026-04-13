// To parse this JSON data, do
//
//     final devicesDataResponseModel = devicesDataResponseModelFromJson(jsonString);

import 'dart:convert';

DevicesDataResponseModel devicesDataResponseModelFromJson(String str) => DevicesDataResponseModel.fromJson(json.decode(str));

String devicesDataResponseModelToJson(DevicesDataResponseModel data) => json.encode(data.toJson());

class DevicesDataResponseModel {
  int? statusCode;
  String? message;
  List<Device>? devices;
  int? totalDevices;

  DevicesDataResponseModel({
    this.statusCode,
    this.message,
    this.devices,
    this.totalDevices,
  });

  factory DevicesDataResponseModel.fromJson(Map<String, dynamic> json) => DevicesDataResponseModel(
    statusCode: json["status_code"],
    message: json["message"],
    devices: json["devices"] == null ? [] : List<Device>.from(json["devices"]!.map((x) => Device.fromJson(x))),
    totalDevices: json["total_devices"],
  );

  Map<String, dynamic> toJson() => {
    "status_code": statusCode,
    "message": message,
    "devices": devices == null ? [] : List<dynamic>.from(devices!.map((x) => x.toJson())),
    "total_devices": totalDevices,
  };
}

class Device {
  String? deviceId;
  String? deviceType;
  String? deviceName;
  String? lastActive;
  String? loginAt;
  String? ipAddress;
  bool? isCurrent;

  Device({
    this.deviceId,
    this.deviceType,
    this.deviceName,
    this.lastActive,
    this.loginAt,
    this.ipAddress,
    this.isCurrent,
  });

  factory Device.fromJson(Map<String, dynamic> json) => Device(
    deviceId: json["device_id"],
    deviceType: json["device_type"],
    deviceName: json["device_name"],
    lastActive: json["last_active"],
    loginAt: json["login_at"],
    ipAddress: json["ip_address"],
    isCurrent: json["is_current"],
  );

  Map<String, dynamic> toJson() => {
    "device_id": deviceId,
    "device_type": deviceType,
    "device_name": deviceName,
    "last_active": lastActive,
    "login_at": loginAt,
    "ip_address": ipAddress,
    "is_current": isCurrent,
  };
}
