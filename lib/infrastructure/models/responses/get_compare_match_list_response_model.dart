
import 'dart:convert';

GetCompareMatchListResponseModel getCompareMatchListResponseModelFromJson(String str) => GetCompareMatchListResponseModel.fromJson(json.decode(str));

String getCompareMatchListResponseModelToJson(GetCompareMatchListResponseModel data) => json.encode(data.toJson());

class GetCompareMatchListResponseModel {
  int? statusCode;
  String? message;
  int? totalCount;
  List<Datum>? data;

  GetCompareMatchListResponseModel({
    this.statusCode,
    this.message,
    this.totalCount,
    this.data,
  });

  factory GetCompareMatchListResponseModel.fromJson(Map<String, dynamic> json) => GetCompareMatchListResponseModel(
    statusCode: json["status_code"],
    message: json["message"],
    totalCount: json["total_count"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status_code": statusCode,
    "message": message,
    "total_count": totalCount,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Datum {
  String? compareId;
  User? currentUser;
  User? matchedUser;
  CompatibilityDimensions? compatibilityDimensions;
  double? averageCompatibility;
  bool? isPurchase;
  String? createdAt;

  Datum({
    this.compareId,
    this.currentUser,
    this.matchedUser,
    this.compatibilityDimensions,
    this.averageCompatibility,
    this.isPurchase,
    this.createdAt,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    compareId: json["compare_id"],
    currentUser: json["current_user"] == null ? null : User.fromJson(json["current_user"]),
    matchedUser: json["matched_user"] == null ? null : User.fromJson(json["matched_user"]),
    compatibilityDimensions: json["compatibility_dimensions"] == null ? null : CompatibilityDimensions.fromJson(json["compatibility_dimensions"]),
    averageCompatibility: json["average_compatibility"]?.toDouble(),
    isPurchase: json["is_purchase"],
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
    "compare_id": compareId,
    "current_user": currentUser?.toJson(),
    "matched_user": matchedUser?.toJson(),
    "compatibility_dimensions": compatibilityDimensions?.toJson(),
    "average_compatibility": averageCompatibility,
    "is_purchase": isPurchase,
    "created_at": createdAt,
  };
}

class CompatibilityDimensions {
  int? energyAlignment;
  int? magneticConnection;
  int? cosmicTiming;
  int? passionIntimacy;
  int? mindHarmony;
  int? lifeRhythms;
  int? heartSync;
  int? wellnessVitality;

  CompatibilityDimensions({
    this.energyAlignment,
    this.magneticConnection,
    this.cosmicTiming,
    this.passionIntimacy,
    this.mindHarmony,
    this.lifeRhythms,
    this.heartSync,
    this.wellnessVitality,
  });

  factory CompatibilityDimensions.fromJson(Map<String, dynamic> json) => CompatibilityDimensions(
    energyAlignment: json["energy_alignment"],
    magneticConnection: json["magnetic_connection"],
    cosmicTiming: json["cosmic_timing"],
    passionIntimacy: json["passion_intimacy"],
    mindHarmony: json["mind_harmony"],
    lifeRhythms: json["life_rhythms"],
    heartSync: json["heart_sync"],
    wellnessVitality: json["wellness_vitality"],
  );

  Map<String, dynamic> toJson() => {
    "energy_alignment": energyAlignment,
    "magnetic_connection": magneticConnection,
    "cosmic_timing": cosmicTiming,
    "passion_intimacy": passionIntimacy,
    "mind_harmony": mindHarmony,
    "life_rhythms": lifeRhythms,
    "heart_sync": heartSync,
    "wellness_vitality": wellnessVitality,
  };
}

class User {
  String? profileUrl;
  String? name;
  String? gender;
  String? dateOfBirth;
  String? birthTime;
  String? placeOfBirth;

  User({
    this.profileUrl,
    this.name,
    this.gender,
    this.dateOfBirth,
    this.birthTime,
    this.placeOfBirth,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    profileUrl: json["profile_url"],
    name: json["name"],
    gender: json["gender"],
    dateOfBirth: json["date_of_birth"],
    birthTime: json["birth_time"],
    placeOfBirth: json["place_of_birth"],
  );

  Map<String, dynamic> toJson() => {
    "profile_url": profileUrl,
    "name": name,
    "gender": gender,
    "date_of_birth": dateOfBirth,
    "birth_time": birthTime,
    "place_of_birth": placeOfBirth,
  };
}
