import 'dart:convert';

SwipeUserResponseModel swipeUserResponseModelFromJson(String str) => SwipeUserResponseModel.fromJson(json.decode(str));

String swipeUserResponseModelToJson(SwipeUserResponseModel data) => json.encode(data.toJson());

class SwipeUserResponseModel {
  bool? success;
  String? message;
  SwipeData? swipeData;
  bool? isMutualMatch;
  MatchedUser? matchedUser;

  SwipeUserResponseModel({
    this.success,
    this.message,
    this.swipeData,
    this.isMutualMatch,
    this.matchedUser,
  });

  factory SwipeUserResponseModel.fromJson(Map<String, dynamic> json) => SwipeUserResponseModel(
    success: json["success"],
    message: json["message"],
    swipeData: json["swipe_data"] == null ? null : SwipeData.fromJson(json["swipe_data"]),
    isMutualMatch: json["is_mutual_match"],
    matchedUser: json["matched_user"] == null ? null : MatchedUser.fromJson(json["matched_user"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "swipe_data": swipeData?.toJson(),
    "is_mutual_match": isMutualMatch,
    "matched_user": matchedUser?.toJson(),
  };
}

class SwipeData {
  String? userId;
  String? matchedProfileUserId;
  String? swipeType;
  String? comment;
  String? createdAt;

  SwipeData({
    this.userId,
    this.matchedProfileUserId,
    this.swipeType,
    this.comment,
    this.createdAt,
  });

  factory SwipeData.fromJson(Map<String, dynamic> json) => SwipeData(
    userId: json["user_id"],
    matchedProfileUserId: json["matched_profile_user_id"],
    swipeType: json["swipe_type"],
    comment: json["comment"],
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "matched_profile_user_id": matchedProfileUserId,
    "swipe_type": swipeType,
    "comment": comment,
    "created_at": createdAt,
  };
}
class MatchedUser {
  String? userId;
  String? name;
  String? username;
  String? profilePicture;
  String? gender;
  String? preferredOpening;

  MatchedUser({
    this.userId,
    this.name,
    this.username,
    this.profilePicture,
    this.gender,
    this.preferredOpening,
  });

  factory MatchedUser.fromJson(Map<String, dynamic> json) => MatchedUser(
    userId: json["user_id"],
    name: json["name"],
    username: json["username"],
    profilePicture: json["profile_picture"],
    gender: json["gender"],
    preferredOpening: json["preferred_opening"],
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "name": name,
    "username": username,
    "profile_picture": profilePicture,
    "gender": gender,
    "preferred_opening": preferredOpening,
  };
}