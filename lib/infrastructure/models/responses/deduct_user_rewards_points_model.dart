import 'dart:convert';

DeductUserRewardsPointsModel deductUserRewardsPointsModelFromJson(String str) => DeductUserRewardsPointsModel.fromJson(json.decode(str));

String deductUserRewardsPointsModelToJson(DeductUserRewardsPointsModel data) => json.encode(data.toJson());

class DeductUserRewardsPointsModel {
  int? statusCode;
  String? message;
  int? rewardsPoints;
  int? pointsChanged;
  String? reason;

  DeductUserRewardsPointsModel({
    this.statusCode,
    this.message,
    this.rewardsPoints,
    this.pointsChanged,
    this.reason,
  });

  factory DeductUserRewardsPointsModel.fromJson(Map<String, dynamic> json) => DeductUserRewardsPointsModel(
    statusCode: json["status_code"],
    message: json["message"],
    rewardsPoints: json["rewards_points"],
    pointsChanged: json["points_changed"],
    reason: json["reason"],
  );

  Map<String, dynamic> toJson() => {
    "status_code": statusCode,
    "message": message,
    "rewards_points": rewardsPoints,
    "points_changed": pointsChanged,
    "reason": reason,
  };
}
