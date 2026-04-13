// To parse this JSON data, do
//
//     final editProfileDataModel = editProfileDataModelFromJson(jsonString);

import 'dart:convert';

EditProfileDataModel editProfileDataModelFromJson(String str) => EditProfileDataModel.fromJson(json.decode(str));

String editProfileDataModelToJson(EditProfileDataModel data) => json.encode(data.toJson());

class EditProfileDataModel {
  double? profileComplete;
  List<String>? photos;
  List<String>? hobbies;
  List<String>? qualities;
  List<String>? language;
  About? about;

  EditProfileDataModel({
    this.profileComplete,
    this.photos,
    this.hobbies,
    this.qualities,
    this.language,
    this.about,
  });

  factory EditProfileDataModel.fromJson(Map<String, dynamic> json) => EditProfileDataModel(
    profileComplete: json["profileComplete"]?.toDouble(),
    photos: json["photos"] == null ? [] : List<String>.from(json["photos"]!.map((x) => x)),
    hobbies: json["hobbies"] == null ? [] : List<String>.from(json["hobbies"]!.map((x) => x)),
    qualities: json["qualities"] == null ? [] : List<String>.from(json["qualities"]!.map((x) => x)),
    language: json["language"] == null ? [] : List<String>.from(json["language"]!.map((x) => x)),
    about: json["about"] == null ? null : About.fromJson(json["about"]),
  );

  Map<String, dynamic> toJson() => {
    "profileComplete": profileComplete,
    "photos": photos == null ? [] : List<dynamic>.from(photos!.map((x) => x)),
    "hobbies": hobbies == null ? [] : List<dynamic>.from(hobbies!.map((x) => x)),
    "qualities": qualities == null ? [] : List<dynamic>.from(qualities!.map((x) => x)),
    "language": language == null ? [] : List<dynamic>.from(language!.map((x) => x)),
    "about": about?.toJson(),
  };
}

class About {
  String? gender;
  String? height;
  String? exercise;
  String? drinking;
  String? smoking;
  List<String>? lookingFor;
  String? kids;
  String? haveKids;
  String? starSign;
  String? religion;
  dynamic work;
  dynamic education;
  dynamic location;

  About({
    this.gender,
    this.height,
    this.exercise,
    this.drinking,
    this.smoking,
    this.lookingFor,
    this.kids,
    this.haveKids,
    this.starSign,
    this.religion,
    this.work,
    this.education,
    this.location,
  });

  factory About.fromJson(Map<String, dynamic> json) => About(
    gender: json["gender"],
    height: json["height"],
    exercise: json["exercise"],
    drinking: json["drinking"],
    smoking: json["smoking"],
    lookingFor: json["looking_for"] == null ? [] : List<String>.from(json["looking_for"]!.map((x) => x)),
    kids: json["kids"],
    haveKids: json["have_kids"],
    starSign: json["star_sign"],
    religion: json["religion"],
    work: json["work"],
    education: json["education"],
    location: json["location"],
  );

  Map<String, dynamic> toJson() => {
    "gender": gender,
    "height": height,
    "exercise": exercise,
    "drinking": drinking,
    "smoking": smoking,
    "looking_for": lookingFor == null ? [] : List<dynamic>.from(lookingFor!.map((x) => x)) ,
    "kids": kids,
    "have_kids": haveKids,
    "star_sign": starSign,
    "religion": religion,
    "work": work,
    "education": education,
    "location": location,
  };

  /*String? getValue(String key) {
    switch (key) {
      case "gender": return gender;
      case "height": return height;
      case "exercise": return exercise;
      case "drinking": return drinking;
      case "smoking": return smoking;
      case "lookingFor": return lookingFor.toString();
      case "kids": return kids;
      case "haveKids": return haveKids;
      case "starSign": return starSign;
      case "religion": return religion;
      case "work": return work?.toString();
      case "education": return education?.toString();
      case "location": return location?.toString();
    }
    return null;
  }*/

}
