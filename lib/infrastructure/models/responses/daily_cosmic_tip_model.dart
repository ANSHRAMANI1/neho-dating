import 'dart:convert';

import 'package:neho_app/infrastructure/models/responses/matched_user_response_model.dart';

DailyCosmicTipModel dailyCosmicTipModelFromJson(String str) => DailyCosmicTipModel.fromJson(json.decode(str));

String dailyCosmicTipModelToJson(DailyCosmicTipModel data) => json.encode(data.toJson());

class DailyCosmicTipModel {
  CosmicTip? cosmicTip;
  List<MatchedUserModel>? topMatches;
  List<MatchedUserModel>? recommendations;
  MatchedUserModel? bestTodayMatch;
  int? totalMatches;
  String? message;
  bool? isSwiped;

  DailyCosmicTipModel({
    this.cosmicTip,
    this.topMatches,
    this.recommendations,
    this.bestTodayMatch,
    this.totalMatches,
    this.message,
    this.isSwiped,
  });

  factory DailyCosmicTipModel.fromJson(Map<String, dynamic> json) => DailyCosmicTipModel(
    cosmicTip: json["cosmic_tip"] == null ? null : CosmicTip.fromJson(json["cosmic_tip"]),
    topMatches: json["top_matches"] == null ? [] : List<MatchedUserModel>.from(json["top_matches"]!.map((x) => MatchedUserModel.fromJson(x))),
    recommendations: json["recommendations"] == null ? [] : List<MatchedUserModel>.from(json["recommendations"]!.map((x) => MatchedUserModel.fromJson(x))),
    bestTodayMatch: json["best_today_match"] == null ? null : MatchedUserModel.fromJson(json["best_today_match"]),
    totalMatches: json["total_matches"],
    message: json["message"],
    isSwiped: json["is_swiped"],
  );

  Map<String, dynamic> toJson() => {
    "cosmic_tip": cosmicTip?.toJson(),
    "best_today_match": bestTodayMatch?.toJson(),
    "top_matches": topMatches == null ? [] : List<dynamic>.from(topMatches!.map((x) => x.toJson())),
    "recommendations": recommendations == null ? [] : List<dynamic>.from(recommendations!.map((x) => x.toJson())),
    "total_matches": totalMatches,
    "message": message,
    "is_swiped": isSwiped,
  };
}

class CosmicTip {
  String? date;
  String? insight;
  bool? isCached;

  CosmicTip({
    this.date,
    this.insight,
    this.isCached,
  });

  factory CosmicTip.fromJson(Map<String, dynamic> json) => CosmicTip(
    date: json["date"],
    insight: json["insight"],
    isCached: json["is_cached"],
  );

  Map<String, dynamic> toJson() => {
    "date": date,
    "insight": insight,
    "is_cached": isCached,
  };
}