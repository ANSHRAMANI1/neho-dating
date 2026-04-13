// To parse this JSON data, do
//
//     final matchedUsersResponseModel = matchedUsersResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';

MatchedUsersResponseModel matchedUsersResponseModelFromJson(String str) => MatchedUsersResponseModel.fromJson(json.decode(str));

String matchedUsersResponseModelToJson(MatchedUsersResponseModel data) => json.encode(data.toJson());

// Helper method to parse nullable objects
T? parseNullableObject<T>(dynamic json, T Function(Map<String, dynamic>) fromJson) {
  if (json == null || (json is Map && json.isEmpty)) {
    return null;
  }
  return fromJson(json as Map<String, dynamic>);
}

class MatchedUsersResponseModel {
  List<MatchedUserModel>? matches;
  int? totalMatches;
  bool? hasMore;
  String? nextCursor;
  int? returnedCount;
  Filters? filters;
  String? message;

  MatchedUsersResponseModel({
    this.matches,
    this.totalMatches,
    this.hasMore,
    this.nextCursor,
    this.returnedCount,
    this.filters,
    this.message,
  });

  factory MatchedUsersResponseModel.fromJson(Map<String, dynamic> json) => MatchedUsersResponseModel(
    matches: json["matches"] == null ? [] : List<MatchedUserModel>.from(json["matches"]!.map((x) => MatchedUserModel.fromJson(x))),
    totalMatches: json["total_matches"],
    hasMore: json["has_more"],
    nextCursor: json["next_cursor"],
    returnedCount: json["returned_count"],
    filters: parseNullableObject(json["filters"], Filters.fromJson),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "matches": matches == null ? [] : List<dynamic>.from(matches!.map((x) => x.toJson())),
    "total_matches": totalMatches,
    "has_more": hasMore,
    "next_cursor": nextCursor,
    "returned_count": returnedCount,
    "filters": filters?.toJson(),
    "message": message,
  };
}

class Filters {
  List<String>? genders;
  String? scoreType;

  Filters({
    this.genders,
    this.scoreType,
  });

  factory Filters.fromJson(Map<String, dynamic> json) => Filters(
    genders: json["genders"] == null ? [] : List<String>.from(json["genders"]!.map((x) => x)),
    scoreType: json["score_type"],
  );

  Map<String, dynamic> toJson() => {
    "genders": genders == null ? [] : List<dynamic>.from(genders!.map((x) => x)),
    "score_type": scoreType,
  };
}

MatchedUserModel matchedUserModelFromJson(String str) => MatchedUserModel.fromJson(json.decode(str));

String matchedUserModelToJson(MatchedUserModel data) => json.encode(data.toJson());

class MatchedUserModel {
  String? userId;
  String? email;
  String? name;
  String? username;
  String? profilePicture;
  String? gender;
  String? dob;
  int? age;
  String? placeOfBirth;
  double? placeBirthLatitude;
  double? placeBirthLongitude;
  String? birthTime;
  String? height;
  String? bio;
  List<String>? language;
  String? religion;
  String? reasonForJoining;
  WorkModel? work;
  EducationModel? education;
  LocationModel? currentLocation;
  List<String>? preferredMeetingGender;
  int? preferredDistanceKm;
  bool? distanceAnywhere;
  List<String>? relationshipGoal;
  List<String>? interests;
  List<String>? valuesInPerson;
  LifestyleModel? lifestyle;
  FamilyModel? family;
  List<String>? photosUrl;
  String? preferredOpening;
  int? boostCount;
  int? streakCount;
  PlanDetailsModel? planDetails;
  int? howMuchProfileCompleted;
  double? cosmicScore;
  double? generalScore;
  String? compatibility;
  bool? isVerified;
  bool? isPremium;
  bool? profileCompleted;
  CommonFields? commonFields;
  List<CompatibilityDimension>? compatibilityDimensions;
  CosmicBreakdown? cosmicBreakdown;
  NumerologyHarmony? numerologyHarmony;
  int? howManyLikeGotMatchedUser;
  bool? isPhotoVerified;
  String? feedStatus;

  MatchedUserModel({
    this.userId,
    this.email,
    this.name,
    this.username,
    this.profilePicture,
    this.gender,
    this.dob,
    this.age,
    this.placeOfBirth,
    this.placeBirthLatitude,
    this.placeBirthLongitude,
    this.birthTime,
    this.height,
    this.bio,
    this.language,
    this.religion,
    this.reasonForJoining,
    this.work,
    this.education,
    this.currentLocation,
    this.preferredMeetingGender,
    this.preferredDistanceKm,
    this.distanceAnywhere,
    this.relationshipGoal,
    this.interests,
    this.valuesInPerson,
    this.lifestyle,
    this.family,
    this.photosUrl,
    this.preferredOpening,
    this.boostCount,
    this.streakCount,
    this.planDetails,
    this.howMuchProfileCompleted,
    this.cosmicScore,
    this.generalScore,
    this.compatibility,
    this.isVerified,
    this.isPremium,
    this.profileCompleted,
    this.commonFields,
    this.compatibilityDimensions,
    this.cosmicBreakdown,
    this.numerologyHarmony,
    this.howManyLikeGotMatchedUser,
    this.isPhotoVerified,
    this.feedStatus,
  });

  factory MatchedUserModel.fromJson(Map<String, dynamic> json) => MatchedUserModel(
    userId: json["user_id"],
    email: json["email"],
    name: json["name"],
    username: json["username"],
    profilePicture: json["profile_picture"],
    gender: json["gender"],
    dob: json["dob"],
    age: json["age"],
    placeOfBirth: json["place_of_birth"],
    placeBirthLatitude: json["place_birth_latitude"]?.toDouble(),
    placeBirthLongitude: json["place_birth_longitude"]?.toDouble(),
    birthTime: json["birth_time"],
    height: json["height"] is int ? json["height"].toString() : json["height"],
    bio: json["bio"],
    language: json["language"] == null ? [] : List<String>.from(json["language"]!.map((x) => x)),
    religion: json["religion"],
    reasonForJoining: json["reason_for_joining"],
    work: parseNullableObject(json["work"], WorkModel.fromJson),
    education: parseNullableObject(json["education"], EducationModel.fromJson),
    currentLocation: parseNullableObject(json["current_location"], LocationModel.fromJson),
    preferredMeetingGender: json["preferred_meeting_gender"] == null ? [] : List<String>.from(json["preferred_meeting_gender"]!.map((x) => x)),
    preferredDistanceKm: json["preferred_distance_km"],
    distanceAnywhere: json["distance_anywhere"],
    relationshipGoal: json["relationship_goal"] == null ? [] : List<String>.from(json["relationship_goal"]!.map((x) => x)),
    interests: json["interests"] == null ? [] : List<String>.from(json["interests"]!.map((x) => x)),
    valuesInPerson: json["values_in_person"] == null ? [] : List<String>.from(json["values_in_person"]!.map((x) => x)),
    lifestyle: parseNullableObject(json["lifestyle"], LifestyleModel.fromJson),
    family: parseNullableObject(json["family"], FamilyModel.fromJson),
    photosUrl: json["photos_url"] == null ? [] : List<String>.from(json["photos_url"]!.map((x) => x)),
    preferredOpening: json["preferred_opening"],
    boostCount: json["boost_count"],
    streakCount: json["streak_count"],
    planDetails: parseNullableObject(json["plan_details"], PlanDetailsModel.fromJson),
    howMuchProfileCompleted: json["how_much_profile_completed"],
    cosmicScore: json["cosmic_score"]?.toDouble(),
    generalScore: json["general_score"]?.toDouble(),
    compatibility: json["compatibility"],
    isVerified: json["is_verified"],
    isPremium: json["is_premium"],
    profileCompleted: json["profile_completed"],
    commonFields: parseNullableObject(json["common_fields"], CommonFields.fromJson),
    compatibilityDimensions: json["compatibility_dimensions"] == null ? [] : List<CompatibilityDimension>.from(json["compatibility_dimensions"]!.map((x) => CompatibilityDimension.fromJson(x))),
    cosmicBreakdown: parseNullableObject(json["cosmic_breakdown"], CosmicBreakdown.fromJson),
    numerologyHarmony: parseNullableObject(json["numerology_harmony"], NumerologyHarmony.fromJson),
    howManyLikeGotMatchedUser: json["how_many_like_got_matched_user"],
    isPhotoVerified: json["is_photo_verified"],
    feedStatus: json["feed_status"],
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "email": email,
    "name": name,
    "username": username,
    "profile_picture": profilePicture,
    "gender": gender,
    "dob": dob,
    "age": age,
    "place_of_birth": placeOfBirth,
    "place_birth_latitude": placeBirthLatitude,
    "place_birth_longitude": placeBirthLongitude,
    "birth_time": birthTime,
    "height": height,
    "bio": bio,
    "language": language == null ? [] : List<dynamic>.from(language!.map((x) => x)),
    "religion": religion,
    "reason_for_joining": reasonForJoining,
    "work": work?.toJson(),
    "education": education?.toJson(),
    "current_location": currentLocation?.toJson(),
    "preferred_meeting_gender": preferredMeetingGender == null ? [] : List<dynamic>.from(preferredMeetingGender!.map((x) => x)),
    "preferred_distance_km": preferredDistanceKm,
    "distance_anywhere": distanceAnywhere,
    "relationship_goal": relationshipGoal == null ? [] : List<dynamic>.from(relationshipGoal!.map((x) => x)),
    "interests": interests == null ? [] : List<dynamic>.from(interests!.map((x) => x)),
    "values_in_person": valuesInPerson == null ? [] : List<dynamic>.from(valuesInPerson!.map((x) => x)),
    "lifestyle": lifestyle?.toJson(),
    "family": family?.toJson(),
    "photos_url": photosUrl == null ? [] : List<dynamic>.from(photosUrl!.map((x) => x)),
    "preferred_opening": preferredOpening,
    "boost_count": boostCount,
    "streak_count": streakCount,
    "plan_details": planDetails?.toJson(),
    "how_much_profile_completed": howMuchProfileCompleted,
    "cosmic_score": cosmicScore,
    "general_score": generalScore,
    "compatibility": compatibility,
    "is_verified": isVerified,
    "is_premium": isPremium,
    "profile_completed": profileCompleted,
    "common_fields": commonFields?.toJson(),
    "compatibility_dimensions": compatibilityDimensions == null ? [] : List<dynamic>.from(compatibilityDimensions!.map((x) => x.toJson())),
    "cosmic_breakdown": cosmicBreakdown?.toJson(),
    "numerology_harmony": numerologyHarmony?.toJson(),
    "how_many_like_got_matched_user": howManyLikeGotMatchedUser,
    "is_photo_verified": isPhotoVerified,
    "feed_status": feedStatus,
  };
}

class CommonFields {
  List<String>? commonLanguages;
  List<String>? commonInterests;
  List<String>? commonValues;
  List<String>? commonRelationshipGoals;
  bool? sameReligion;
  bool? sameCollege;
  bool? sameCompany;
  String? distance;
  LifestyleMatches? lifestyleMatches;
  FamilyMatches? familyMatches;

  CommonFields({
    this.commonLanguages,
    this.commonInterests,
    this.commonValues,
    this.commonRelationshipGoals,
    this.sameReligion,
    this.sameCollege,
    this.sameCompany,
    this.distance,
    this.lifestyleMatches,
    this.familyMatches,
  });

  factory CommonFields.fromJson(Map<String, dynamic> json) => CommonFields(
    commonLanguages: json["common_languages"] == null ? [] : List<String>.from(json["common_languages"]!.map((x) => x)),
    commonInterests: json["common_interests"] == null ? [] : List<String>.from(json["common_interests"]!.map((x) => x)),
    commonValues: json["common_values"] == null ? [] : List<String>.from(json["common_values"]!.map((x) => x)),
    commonRelationshipGoals: json["common_relationship_goals"] == null ? [] : List<String>.from(json["common_relationship_goals"]!.map((x) => x)),
    sameReligion: json["same_religion"],
    sameCollege: json["same_college"],
    sameCompany: json["same_company"],
    distance: json["distance"],
    lifestyleMatches: parseNullableObject(json["lifestyle_matches"], LifestyleMatches.fromJson),
    familyMatches: parseNullableObject(json["family_matches"], FamilyMatches.fromJson),
  );

  Map<String, dynamic> toJson() => {
    "common_languages": commonLanguages == null ? [] : List<dynamic>.from(commonLanguages!.map((x) => x)),
    "common_interests": commonInterests == null ? [] : List<dynamic>.from(commonInterests!.map((x) => x)),
    "common_values": commonValues == null ? [] : List<dynamic>.from(commonValues!.map((x) => x)),
    "common_relationship_goals": commonRelationshipGoals == null ? [] : List<dynamic>.from(commonRelationshipGoals!.map((x) => x)),
    "same_religion": sameReligion,
    "same_college": sameCollege,
    "same_company": sameCompany,
    "distance": distance,
    "lifestyle_matches": lifestyleMatches?.toJson(),
    "family_matches": familyMatches?.toJson(),
  };
}

class FamilyMatches {
  bool? wantKidsMatch;

  FamilyMatches({
    this.wantKidsMatch,
  });

  factory FamilyMatches.fromJson(Map<String, dynamic> json) => FamilyMatches(
    wantKidsMatch: json["want_kids_match"],
  );

  Map<String, dynamic> toJson() => {
    "want_kids_match": wantKidsMatch,
  };
}

class LifestyleMatches {
  bool? drinkingMatch;
  bool? smokingMatch;
  bool? workoutMatch;
  bool? starSignMatch;

  LifestyleMatches({
    this.drinkingMatch,
    this.smokingMatch,
    this.workoutMatch,
    this.starSignMatch,
  });

  factory LifestyleMatches.fromJson(Map<String, dynamic> json) => LifestyleMatches(
    drinkingMatch: json["drinking_match"],
    smokingMatch: json["smoking_match"],
    workoutMatch: json["workout_match"],
    starSignMatch: json["star_sign_match"],
  );

  Map<String, dynamic> toJson() => {
    "drinking_match": drinkingMatch,
    "smoking_match": smokingMatch,
    "workout_match": workoutMatch,
    "star_sign_match": starSignMatch,
  };
}

class CompatibilityDimension {
  String? dimension;
  int? percentage;

  CompatibilityDimension({
    this.dimension,
    this.percentage,
  });

  factory CompatibilityDimension.fromJson(Map<String, dynamic> json) => CompatibilityDimension(
    dimension: json["dimension"],
    percentage: json["percentage"],
  );

  Map<String, dynamic> toJson() => {
    "dimension": dimension,
    "percentage": percentage,
  };
}

class CosmicBreakdown {
  List<Aspect>? aspects;
  String? compatibilityQuote;

  CosmicBreakdown({
    this.aspects,
    this.compatibilityQuote,
  });

  factory CosmicBreakdown.fromJson(Map<String, dynamic> json) => CosmicBreakdown(
    aspects: json["aspects"] == null ? [] : List<Aspect>.from(json["aspects"]!.map((x) => Aspect.fromJson(x))),
    compatibilityQuote: json["compatibility_quote"],
  );

  Map<String, dynamic> toJson() => {
    "aspects": aspects == null ? [] : List<dynamic>.from(aspects!.map((x) => x.toJson())),
    "compatibility_quote": compatibilityQuote,
  };
}

class Aspect {
  String? name;
  String? status;
  String? description;

  Aspect({
    this.name,
    this.status,
    this.description,
  });

  factory Aspect.fromJson(Map<String, dynamic> json) => Aspect(
    name: json["name"],
    status: json["status"],
    description: json["description"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "status": status,
    "description": description,
  };
}

class NumerologyHarmony {
  NumerologyUser? currentUser;
  NumerologyUser? matchedUser;

  NumerologyHarmony({
    this.currentUser,
    this.matchedUser,
  });

  factory NumerologyHarmony.fromJson(Map<String, dynamic> json) => NumerologyHarmony(
    currentUser: parseNullableObject(json["current_user"], NumerologyUser.fromJson),
    matchedUser: parseNullableObject(json["matched_user"], NumerologyUser.fromJson),
  );

  Map<String, dynamic> toJson() => {
    "current_user": currentUser?.toJson(),
    "matched_user": matchedUser?.toJson(),
  };
}

class NumerologyUser {
  String? name;
  int? lifePath;
  String? trait;

  NumerologyUser({
    this.name,
    this.lifePath,
    this.trait,
  });

  factory NumerologyUser.fromJson(Map<String, dynamic> json) => NumerologyUser(
    name: json["name"],
    lifePath: json["life_path"],
    trait: json["trait"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "life_path": lifePath,
    "trait": trait,
  };
}
