//
// import 'dart:convert';
//
// MutualMatchesResponseModel mutualMatchesResponseModelFromJson(String str) => MutualMatchesResponseModel.fromJson(json.decode(str));
//
// String mutualMatchesResponseModelToJson(MutualMatchesResponseModel data) => json.encode(data.toJson());
//
// class MutualMatchesResponseModel {
//   int? limit;
//   List<Match>? matches;
//   int? page;
//   bool? success;
//   int? totalMatches;
//   int? totalPages;
//
//   MutualMatchesResponseModel({
//     this.limit,
//     this.matches,
//     this.page,
//     this.success,
//     this.totalMatches,
//     this.totalPages,
//   });
//
//   factory MutualMatchesResponseModel.fromJson(Map<String, dynamic> json) => MutualMatchesResponseModel(
//     limit: json["limit"],
//     matches: json["matches"] == null ? [] : List<Match>.from(json["matches"]!.map((x) => Match.fromJson(x))),
//     page: json["page"],
//     success: json["success"],
//     totalMatches: json["total_matches"],
//     totalPages: json["total_pages"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "limit": limit,
//     "matches": matches == null ? [] : List<dynamic>.from(matches!.map((x) => x.toJson())),
//     "page": page,
//     "success": success,
//     "total_matches": totalMatches,
//     "total_pages": totalPages,
//   };
// }
//
// class Match {
//   String? otherPreferredOpening;
//   String? otherUserId;
//   String? otherUserName;
//   String? otherUserPhotoUrl;
//   String? otherUserUsername;
//
//   Match({
//     this.otherPreferredOpening,
//     this.otherUserId,
//     this.otherUserName,
//     this.otherUserPhotoUrl,
//     this.otherUserUsername,
//   });
//
//   factory Match.fromJson(Map<String, dynamic> json) => Match(
//     otherPreferredOpening: json["other_preferred_opening"],
//     otherUserId: json["other_user_id"],
//     otherUserName: json["other_user_name"],
//     otherUserPhotoUrl: json["other_user_photo_url"],
//     otherUserUsername: json["other_user_username"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "other_preferred_opening": otherPreferredOpening,
//     "other_user_id": otherUserId,
//     "other_user_name": otherUserName,
//     "other_user_photo_url": otherUserPhotoUrl,
//     "other_user_username": otherUserUsername,
//   };
// }
// To parse this JSON data, do
//
//     final mutualMatchesResponseModel = mutualMatchesResponseModelFromJson(jsonString);

import 'dart:convert';

MutualMatchesResponseModel mutualMatchesResponseModelFromJson(String str) => MutualMatchesResponseModel.fromJson(json.decode(str));

String mutualMatchesResponseModelToJson(MutualMatchesResponseModel data) => json.encode(data.toJson());

class MutualMatchesResponseModel {
  bool? success;
  int? totalMatches;
  int? returnedCount;
  bool? hasMore;
  String? nextCursor;
  List<Match>? matches;

  MutualMatchesResponseModel({
    this.success,
    this.totalMatches,
    this.returnedCount,
    this.hasMore,
    this.nextCursor,
    this.matches,
  });

  factory MutualMatchesResponseModel.fromJson(Map<String, dynamic> json) => MutualMatchesResponseModel(
    success: json["success"],
    totalMatches: json["total_matches"],
    returnedCount: json["returned_count"],
    hasMore: json["has_more"],
    nextCursor: json["next_cursor"],
    matches: json["matches"] == null ? [] : List<Match>.from(json["matches"]!.map((x) => Match.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "total_matches": totalMatches,
    "returned_count": returnedCount,
    "has_more": hasMore,
    "next_cursor": nextCursor,
    "matches": matches == null ? [] : List<dynamic>.from(matches!.map((x) => x.toJson())),
  };
}

class Match {
  String? otherUserId;
  String? otherUserName;
  String? otherUserUsername;
  String? otherUserPhotoUrl;
  String? otherPreferredOpening;

  Match({
    this.otherUserId,
    this.otherUserName,
    this.otherUserUsername,
    this.otherUserPhotoUrl,
    this.otherPreferredOpening,
  });

  factory Match.fromJson(Map<String, dynamic> json) => Match(
    otherUserId: json["other_user_id"],
    otherUserName: json["other_user_name"],
    otherUserUsername: json["other_user_username"],
    otherUserPhotoUrl: json["other_user_photo_url"],
    otherPreferredOpening: json["other_preferred_opening"],
  );

  Map<String, dynamic> toJson() => {
    "other_user_id": otherUserId,
    "other_user_name": otherUserName,
    "other_user_username": otherUserUsername,
    "other_user_photo_url": otherUserPhotoUrl,
    "other_preferred_opening": otherPreferredOpening,
  };
}
