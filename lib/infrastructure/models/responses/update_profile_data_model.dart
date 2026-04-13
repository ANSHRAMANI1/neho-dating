
import 'dart:convert';

UpdateProfileDataResponseModel updateProfileDataResponseModelFromJson(String str) => UpdateProfileDataResponseModel.fromJson(json.decode(str));

String updateProfileDataResponseModelToJson(UpdateProfileDataResponseModel data) => json.encode(data.toJson());

class UpdateProfileDataResponseModel {
  String? id;
  String? email;
  String? fullName;
  String? profilePicture;
  String? dateOfBirth;
  String? gender;
  String? bio;
  List<String>? interests;
  String? location;
  String? authProvider;
  bool? isActive;
  bool? isVerified;
  bool? isPremium;
  String? createdAt;
  String? lastLogin;

  UpdateProfileDataResponseModel({
    this.id,
    this.email,
    this.fullName,
    this.profilePicture,
    this.dateOfBirth,
    this.gender,
    this.bio,
    this.interests,
    this.location,
    this.authProvider,
    this.isActive,
    this.isVerified,
    this.isPremium,
    this.createdAt,
    this.lastLogin,
  });

  factory UpdateProfileDataResponseModel.fromJson(Map<String, dynamic> json) => UpdateProfileDataResponseModel(
    id: json["_id"],
    email: json["email"],
    fullName: json["full_name"],
    profilePicture: json["profile_picture"],
    dateOfBirth: json["date_of_birth"],
    gender: json["gender"],
    bio: json["bio"],
    interests: json["interests"] == null ? [] : List<String>.from(json["interests"]!.map((x) => x)),
    location: json["location"],
    authProvider: json["auth_provider"],
    isActive: json["is_active"],
    isVerified: json["is_verified"],
    isPremium: json["is_premium"],
    createdAt: json["created_at"],
    lastLogin: json["last_login"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "email": email,
    "full_name": fullName,
    "profile_picture": profilePicture,
    "date_of_birth": dateOfBirth,
    "gender": gender,
    "bio": bio,
    "interests": interests == null ? [] : List<dynamic>.from(interests!.map((x) => x)),
    "location": location,
    "auth_provider": authProvider,
    "is_active": isActive,
    "is_verified": isVerified,
    "is_premium": isPremium,
    "created_at": createdAt,
    "last_login": lastLogin,
  };
}
