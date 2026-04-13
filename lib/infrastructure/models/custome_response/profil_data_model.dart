
import 'dart:convert';

ProfileDataModel profileDataModelFromJson(String str) => ProfileDataModel.fromJson(json.decode(str));

String profileDataModelToJson(ProfileDataModel data) => json.encode(data.toJson());

class ProfileDataModel {
  String? profileImage;
  String? userName;
  num? profileCompleted;
  String? planStatus;
  int? boostCount;
  int? streakCount;
  int? longStreak;
  List<Plan>? plans;

  ProfileDataModel({
    this.profileImage,
    this.userName,
    this.profileCompleted,
    this.planStatus,
    this.boostCount,
    this.streakCount,
    this.longStreak,
    this.plans,
  });

  factory ProfileDataModel.fromJson(Map<String, dynamic> json) => ProfileDataModel(
    profileImage: json["profileImage"],
    userName: json["userName"],
    profileCompleted: json["profileCompleted"],
    planStatus: json["planStatus"],
    boostCount: json["boostCount"],
    streakCount: json["streakCount"],
    longStreak: json["longStreak"],
    plans: json["plans"] == null ? [] : List<Plan>.from(json["plans"]!.map((x) => Plan.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "profileImage": profileImage,
    "userName": userName,
    "profileCompleted": profileCompleted,
    "planStatus": planStatus,
    "boostCount": boostCount,
    "streakCount": streakCount,
    "longStreak": longStreak,
    "plans": plans == null ? [] : List<dynamic>.from(plans!.map((x) => x.toJson())),
  };
}

class Plan {
  String? planName;
  String? planDes;
  String? monthlyPrice;
  String? customPrice;
  List<String>? features;

  Plan({
    this.planName,
    this.planDes,
    this.monthlyPrice,
    this.customPrice,
    this.features,
  });

  factory Plan.fromJson(Map<String, dynamic> json) => Plan(
    planName: json["planName"],
    planDes: json["planDes"],
    monthlyPrice: json["monthlyPrice"],
    customPrice: json["customPrice"],
    features: json["features"] == null ? [] : List<String>.from(json["features"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "planName": planName,
    "planDes": planDes,
    "monthlyPrice": monthlyPrice,
    "customPrice": customPrice,
    "features": features == null ? [] : List<dynamic>.from(features!.map((x) => x)),
  };
}
