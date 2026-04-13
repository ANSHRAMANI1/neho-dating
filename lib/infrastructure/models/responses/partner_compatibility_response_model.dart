import 'dart:convert';

PartnerCompatibilityResponseModel partnerCompatibilityResponseModelFromJson(String str) => PartnerCompatibilityResponseModel.fromJson(json.decode(str));

String partnerCompatibilityResponseModelToJson(PartnerCompatibilityResponseModel data) => json.encode(data.toJson());

class PartnerCompatibilityResponseModel {
  bool? success;
  String? message;
  User? currentUser;
  User? matchedUser;
  CompatibilityDimensions? compatibilityDimensions;
  double? averageCompatibility;

  PartnerCompatibilityResponseModel({
    this.success,
    this.message,
    this.currentUser,
    this.matchedUser,
    this.compatibilityDimensions,
    this.averageCompatibility,
  });

  factory PartnerCompatibilityResponseModel.fromJson(Map<String, dynamic> json) => PartnerCompatibilityResponseModel(
    success: json["success"],
    message: json["message"],
    currentUser: json["current_user"] == null ? null : User.fromJson(json["current_user"]),
    matchedUser: json["matched_user"] == null ? null : User.fromJson(json["matched_user"]),
    compatibilityDimensions: json["compatibility_dimensions"] == null ? null : CompatibilityDimensions.fromJson(json["compatibility_dimensions"]),
    averageCompatibility: json["average_compatibility"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "current_user": currentUser?.toJson(),
    "matched_user": matchedUser?.toJson(),
    "compatibility_dimensions": compatibilityDimensions?.toJson(),
    "average_compatibility": averageCompatibility,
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
  String? dateOfBirth;
  String? birthTime;
  String? placeOfBirth;
  String? gender;

  User({
    this.profileUrl,
    this.name,
    this.dateOfBirth,
    this.birthTime,
    this.placeOfBirth,
    this.gender,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    profileUrl: json["profile_url"],
    name: json["name"],
    dateOfBirth: json["date_of_birth"],
    birthTime: json["birth_time"],
    placeOfBirth: json["place_of_birth"],
    gender: json["gender"],
  );

  Map<String, dynamic> toJson() => {
    "profile_url": profileUrl,
    "name": name,
    "date_of_birth": dateOfBirth,
    "birth_time": birthTime,
    "place_of_birth": placeOfBirth,
    "gender": gender,
  };
}