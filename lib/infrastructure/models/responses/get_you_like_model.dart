import 'dart:convert';

import 'package:neho_app/UI/common_widgets/neho_swiper_src/controller/card_stack_swiper_controller.dart';

GetYouLikeModel getYouLikeModelFromJson(String str) => GetYouLikeModel.fromJson(json.decode(str));

String getYouLikeModelToJson(GetYouLikeModel data) => json.encode(data.toJson());

class GetYouLikeModel {
  int? totalLikes;
  int? returnedCount;
  bool? hasMore;
  String? nextCursor;
  List<LikeUserModel>? users;
  String? message;

  GetYouLikeModel({
    this.totalLikes,
    this.returnedCount,
    this.hasMore,
    this.nextCursor,
    this.users,
    this.message,
  });

  factory GetYouLikeModel.fromJson(Map<String, dynamic> json) => GetYouLikeModel(
    totalLikes: json["total_likes"],
    returnedCount: json["returned_count"],
    hasMore: json["has_more"],
    nextCursor: json["next_cursor"],
    users: json["users"] == null ? [] : List<LikeUserModel>.from(json["users"]!.map((x) => LikeUserModel.fromJson(x))),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "total_likes": totalLikes,
    "returned_count": returnedCount,
    "has_more": hasMore,
    "next_cursor": nextCursor,
    "users": users == null ? [] : List<dynamic>.from(users!.map((x) => x.toJson())),
    "message": message,
  };
}

class LikeUserModel {
  String? userId;
  String? username;
  String? name;
  String? gender;
  String? profilePicture;
  int? age;
  bool? isCosmicBoosted;
  bool? isPhotoVerified;
  bool? isPremium;
  double? distanceKm;
  int? howManyLikeGotMatchedUser;
  int? originalIndex;
  CardStackSwiperController? cardStackSwiperController;
  bool? swipeLeft;
  bool? swipeRight;

  LikeUserModel({
    this.userId,
    this.username,
    this.name,
    this.gender,
    this.profilePicture,
    this.age,
    this.isCosmicBoosted,
    this.isPhotoVerified,
    this.isPremium,
    this.distanceKm,
    this.howManyLikeGotMatchedUser,
    this.originalIndex,
    this.cardStackSwiperController,
    this.swipeLeft,
    this.swipeRight,
  });

  factory LikeUserModel.fromJson(Map<String, dynamic> json) => LikeUserModel(
    userId: json["user_id"],
    username: json["username"],
    name: json["name"],
    gender: json["gender"],
    profilePicture: json["profile_picture"],
    age: json["age"],
    isCosmicBoosted: json["is_cosmic_boosted"],
    isPhotoVerified: json["is_photo_verified"],
    isPremium: json["is_premium"],
    distanceKm: json["distance_km"]?.toDouble(),
    howManyLikeGotMatchedUser: json["how_many_like_got_matched_user"],
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "username": username,
    "name": name,
    "gender": gender,
    "profile_picture": profilePicture,
    "age": age,
    "is_cosmic_boosted": isCosmicBoosted,
    "is_photo_verified": isPhotoVerified,
    "is_premium": isPremium,
    "distance_km": distanceKm,
    "how_many_like_got_matched_user": howManyLikeGotMatchedUser,
  };
}