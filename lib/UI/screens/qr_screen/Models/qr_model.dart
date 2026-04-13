// To parse this JSON data, do
//
//     final qrModel = qrModelFromJson(jsonString);

import 'dart:convert';

QrModel qrModelFromJson(String str) => QrModel.fromJson(json.decode(str));

String qrModelToJson(QrModel data) => json.encode(data.toJson());

class QrModel {
  List<QrCode>? qrCodes;
  int? total;

  QrModel({
    this.qrCodes,
    this.total,
  });

  factory QrModel.fromJson(Map<String, dynamic> json) => QrModel(
    qrCodes: json["qr_codes"] == null ? [] : List<QrCode>.from(json["qr_codes"]!.map((x) => QrCode.fromJson(x))),
    total: json["total"],
  );

  Map<String, dynamic> toJson() => {
    "qr_codes": qrCodes == null ? [] : List<dynamic>.from(qrCodes!.map((x) => x.toJson())),
    "total": total,
  };
}

class QrCode {
  String? colorHex;
  DateTime? createdAt;
  bool? hasLogo;
  String? logoUrl;
  String? qrCodeId;
  String? qrCodeUrl;
  String? scanUrl;
  DateTime? updatedAt;
  String? userId;

  QrCode({
    this.colorHex,
    this.createdAt,
    this.hasLogo,
    this.logoUrl,
    this.qrCodeId,
    this.qrCodeUrl,
    this.scanUrl,
    this.updatedAt,
    this.userId,
  });

  factory QrCode.fromJson(Map<String, dynamic> json) => QrCode(
    colorHex: json["color_hex"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    hasLogo: json["has_logo"],
    logoUrl: json["logo_url"],
    qrCodeId: json["qr_code_id"],
    qrCodeUrl: json["qr_code_url"],
    scanUrl: json["scan_url"],
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    userId: json["user_id"],
  );

  Map<String, dynamic> toJson() => {
    "color_hex": colorHex,
    "created_at": createdAt?.toIso8601String(),
    "has_logo": hasLogo,
    "logo_url": logoUrl,
    "qr_code_id": qrCodeId,
    "qr_code_url": qrCodeUrl,
    "scan_url": scanUrl,
    "updated_at": updatedAt?.toIso8601String(),
    "user_id": userId,
  };
}
