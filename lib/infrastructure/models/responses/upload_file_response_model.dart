import 'dart:convert';

UploadFileResponseModel uploadFileResponseModelFromJson(String str) => UploadFileResponseModel.fromJson(json.decode(str));

String uploadFileResponseModelToJson(UploadFileResponseModel data) => json.encode(data.toJson());

class UploadFileResponseModel {
  String? contentType;
  String? fileName;
  int? fileSize;
  String? message;
  String? publicUrl;
  bool? success;

  UploadFileResponseModel({
    this.contentType,
    this.fileName,
    this.fileSize,
    this.message,
    this.publicUrl,
    this.success,
  });

  factory UploadFileResponseModel.fromJson(Map<String, dynamic> json) => UploadFileResponseModel(
    contentType: json["content_type"],
    fileName: json["file_name"],
    fileSize: json["file_size"],
    message: json["message"],
    publicUrl: json["public_url"],
    success: json["success"],
  );

  Map<String, dynamic> toJson() => {
    "content_type": contentType,
    "file_name": fileName,
    "file_size": fileSize,
    "message": message,
    "public_url": publicUrl,
    "success": success,
  };
}