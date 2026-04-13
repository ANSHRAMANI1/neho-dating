import 'dart:convert';

CompleteProfileRequestModel completeProfileRequestModelFromJson(String str) =>
    CompleteProfileRequestModel.fromJson(json.decode(str));

String completeProfileRequestModelToJson(CompleteProfileRequestModel data) =>
    json.encode(data.toJson());

CompatibilityUpdateRequestModel compatibilityUpdateRequestModelFromJson(String str) =>
    CompatibilityUpdateRequestModel.fromJson(json.decode(str));

String compatibilityUpdateRequestModelToJson(CompatibilityUpdateRequestModel data) =>
    json.encode(data.toJson());

class CompatibilityUpdateRequestModel {
  String? birthTime;
  String? dob;
  String? gender;
  String? name;
  double? placeBirthLatitude;
  double? placeBirthLongitude;
  String? placeOfBirth;
  String? reasonForJoining;
  String? username;

  CompatibilityUpdateRequestModel({
    this.birthTime,
    this.dob,
    this.gender,
    this.name,
    this.placeBirthLatitude,
    this.placeBirthLongitude,
    this.placeOfBirth,
    this.reasonForJoining,
    this.username,
  });

  factory CompatibilityUpdateRequestModel.fromJson(Map<String, dynamic> json) =>
      CompatibilityUpdateRequestModel(
        birthTime: json["birth_time"],
        dob: json["dob"],
        gender: json["gender"],
        name: json["name"],
        placeBirthLatitude: json["place_birth_latitude"]?.toDouble(),
        placeBirthLongitude: json["place_birth_longitude"]?.toDouble(),
        placeOfBirth: json["place_of_birth"],
        reasonForJoining: json["reason_for_joining"],
        username: json["username"],
      );

  Map<String, dynamic> toJson() => {
    "birth_time": birthTime,
    "dob": dob,
    "gender": gender,
    "name": name,
    "place_birth_latitude": placeBirthLatitude,
    "place_birth_longitude": placeBirthLongitude,
    "place_of_birth": placeOfBirth,
    "reason_for_joining": reasonForJoining,
    "username": username,
  };
}

class CompleteProfileRequestModel {
  String? birthTime;
  bool? distanceAnywhere;
  String? dob;
  FamilyRequestModel? family;
  String? gender;
  String? height;
  List<String>? interests;
  LifestyleRequestModel? lifestyle;
  String? name;
  List<String>? photosUrl;
  double? placeBirthLatitude;
  double? placeBirthLongitude;
  String? placeOfBirth;
  int? preferredDistanceKm;
  List<String>? preferredMeetingGender;
  String? preferredOpening;
  String? reasonForJoining;
  List<String>? relationshipGoal;
  String? username;
  List<String>? valuesInPerson;

  CompleteProfileRequestModel({
    this.birthTime,
    this.distanceAnywhere,
    this.dob,
    this.family,
    this.gender,
    this.height,
    this.interests,
    this.lifestyle,
    this.name,
    this.photosUrl,
    this.placeBirthLatitude,
    this.placeBirthLongitude,
    this.placeOfBirth,
    this.preferredDistanceKm,
    this.preferredMeetingGender,
    this.preferredOpening,
    this.reasonForJoining,
    this.relationshipGoal,
    this.username,
    this.valuesInPerson,
  });

  factory CompleteProfileRequestModel.fromJson(Map<String, dynamic> json) =>
      CompleteProfileRequestModel(
        birthTime: json["birth_time"],
        distanceAnywhere: json["distance_anywhere"],
        dob: json["dob"],
        family: json["family"] == null
            ? null
            : FamilyRequestModel.fromJson(json["family"]),
        gender: json["gender"],
        height: json["height"],
        interests: json["interests"] == null
            ? []
            : List<String>.from(json["interests"]!.map((x) => x)),
        lifestyle: json["lifestyle"] == null
            ? null
            : LifestyleRequestModel.fromJson(json["lifestyle"]),
        name: json["name"],
        photosUrl: json["photos_url"] == null
            ? []
            : List<String>.from(json["photos_url"]!.map((x) => x)),
        placeBirthLatitude: json["place_birth_latitude"]?.toDouble(),
        placeBirthLongitude: json["place_birth_longitude"]?.toDouble(),
        placeOfBirth: json["place_of_birth"],
        preferredDistanceKm: json["preferred_distance_km"],
        preferredMeetingGender: json["preferred_meeting_gender"] == null
            ? []
            : List<String>.from(
                json["preferred_meeting_gender"]!.map((x) => x),
              ),
        preferredOpening: json["preferred_opening"],
        reasonForJoining: json["reason_for_joining"],
        relationshipGoal: json["relationship_goal"] == null
            ? []
            : List<String>.from(json["relationship_goal"]!.map((x) => x)),
        username: json["username"],
        valuesInPerson: json["values_in_person"] == null
            ? []
            : List<String>.from(json["values_in_person"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
    "birth_time": birthTime,
    "distance_anywhere": distanceAnywhere,
    "dob": dob,
    "family": family?.toJson(),
    "gender": gender,
    "height": height,
    "interests": interests == null
        ? []
        : List<dynamic>.from(interests!.map((x) => x)),
    "lifestyle": lifestyle?.toJson(),
    "name": name,
    "photos_url": photosUrl == null
        ? []
        : List<dynamic>.from(photosUrl!.map((x) => x)),
    "place_birth_latitude": placeBirthLatitude,
    "place_birth_longitude": placeBirthLongitude,
    "place_of_birth": placeOfBirth,
    "preferred_distance_km": preferredDistanceKm,
    "preferred_meeting_gender": preferredMeetingGender == null
        ? []
        : List<dynamic>.from(preferredMeetingGender!.map((x) => x)),
    "preferred_opening": preferredOpening,
    "reason_for_joining": reasonForJoining,
    "relationship_goal": relationshipGoal == null
        ? []
        : List<dynamic>.from(relationshipGoal!.map((x) => x)),
    "username": username,
    "values_in_person": valuesInPerson == null
        ? []
        : List<dynamic>.from(valuesInPerson!.map((x) => x)),
  };
}

FamilyRequestModel familyRequestModelFromJson(String str) =>
    FamilyRequestModel.fromJson(json.decode(str));

String familyRequestModelToJson(FamilyRequestModel data) =>
    json.encode(data.toJson());

class FamilyRequestModel {
  String? haveKids;
  String? wantKids;

  FamilyRequestModel({this.haveKids, this.wantKids});

  factory FamilyRequestModel.fromJson(Map<String, dynamic> json) =>
      FamilyRequestModel(
        haveKids: json["have_kids"],
        wantKids: json["want_kids"],
      );

  Map<String, dynamic> toJson() => {
    "have_kids": haveKids,
    "want_kids": wantKids,
  };
}

LifestyleRequestModel lifestyleRequestModelFromJson(String str) =>
    LifestyleRequestModel.fromJson(json.decode(str));

String lifestyleRequestModelToJson(LifestyleRequestModel data) =>
    json.encode(data.toJson());

class LifestyleRequestModel {
  String? drinking;
  String? smoking;
  String? starSign;
  String? workout;

  LifestyleRequestModel({
    this.drinking,
    this.smoking,
    this.starSign,
    this.workout,
  });

  factory LifestyleRequestModel.fromJson(Map<String, dynamic> json) =>
      LifestyleRequestModel(
        drinking: json["drinking"],
        smoking: json["smoking"],
        starSign: json["star_sign"],
        workout: json["workout"],
      );

  Map<String, dynamic> toJson() => {
    "drinking": drinking,
    "smoking": smoking,
    "star_sign": starSign,
    "workout": workout,
  };
}
