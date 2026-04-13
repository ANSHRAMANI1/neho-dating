// To parse this JSON data, do
//
//     final interestDataResponseModel = interestDataResponseModelFromJson(jsonString);

import 'dart:convert';

InterestDataResponseModel interestDataResponseModelFromJson(String str) => InterestDataResponseModel.fromJson(json.decode(str));

String interestDataResponseModelToJson(InterestDataResponseModel data) => json.encode(data.toJson());

class InterestDataResponseModel {
  List<String>? interests;
  int? total;

  InterestDataResponseModel({
    this.interests,
    this.total,
  });

  factory InterestDataResponseModel.fromJson(Map<String, dynamic> json) => InterestDataResponseModel(
    interests: json["interests"] == null ? [] : List<String>.from(json["interests"]!.map((x) => x)),
    total: json["total"],
  );

  Map<String, dynamic> toJson() => {
    "interests": interests == null ? [] : List<dynamic>.from(interests!.map((x) => x)),
    "total": total,
  };
}
