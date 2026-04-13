import 'dart:convert';

AdmitRewardPointsModel admitRewardPointsModelFromJson(String str) =>
    AdmitRewardPointsModel.fromJson(json.decode(str));

String admitRewardPointsModelToJson(AdmitRewardPointsModel data) =>
    json.encode(data.toJson());

class AdmitRewardPointsModel {
  int? statusCode;
  String? message;
  int? totalCount;
  int? rewardPoints;
  int? dailyStreakCount;
  List<String>? weekDayStatus;
  List<RewardDataModel>? data;

  AdmitRewardPointsModel({
    this.statusCode,
    this.message,
    this.totalCount,
    this.rewardPoints,
    this.dailyStreakCount,
    this.weekDayStatus,
    this.data,
  });

  factory AdmitRewardPointsModel.fromJson(Map<String, dynamic> json) =>
      AdmitRewardPointsModel(
        statusCode: json["status_code"],
        message: json["message"],
        totalCount: json["total_count"],
        rewardPoints: json["rewards_points"],
        dailyStreakCount: json["daily_streak_count"],
        weekDayStatus: json["days_streak"] == null
            ? []
            : List<String>.from(
                json["days_streak"]!.map((x) => x.toString()),
              ),
        data: json["data"] == null
            ? []
            : List<RewardDataModel>.from(
                json["data"]!.map((x) => RewardDataModel.fromJson(x)),
              ),
      );

  Map<String, dynamic> toJson() => {
    "status_code": statusCode,
    "message": message,
    "total_count": totalCount,
    "rewards_points": rewardPoints,
    "daily_streak_count": dailyStreakCount,
    "days_streak": weekDayStatus == null
        ? []
        : List<dynamic>.from(weekDayStatus!.map((x) => x)),
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class RewardDataModel {
  String? id;
  String? title;
  String? body;
  int? maxCount;
  bool? isDeducted;
  String? createdAt;
  String? updatedAt;

  RewardDataModel({
    this.id,
    this.title,
    this.body,
    this.maxCount,
    this.isDeducted,
    this.createdAt,
    this.updatedAt,
  });

  factory RewardDataModel.fromJson(Map<String, dynamic> json) =>
      RewardDataModel(
        id: json["_id"],
        title: json["title"],
        body: json["body"],
        maxCount: json["max_count"],
        isDeducted: json["is_deducted"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "body": body,
    "max_count": maxCount,
    "is_deducted": isDeducted,
    "created_at": createdAt,
    "updated_at": updatedAt,
  };
}
