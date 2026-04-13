import 'dart:convert';

AdvanceFilterRequestModel advanceFilterRequestModelFromJson(String str) => AdvanceFilterRequestModel.fromJson(json.decode(str));

String advanceFilterRequestModelToJson(AdvanceFilterRequestModel data) => json.encode(data.toJson());

class AdvanceFilterRequestModel {
  List<String>? relationshipGoal;
  List<String>? interests;
  int? minHeight;
  int? maxHeight;
  String? workout;
  String? drinking;
  String? smoking;
  String? starSign;
  String? religion;

  AdvanceFilterRequestModel({
    this.relationshipGoal,
    this.interests,
    this.minHeight,
    this.maxHeight,
    this.workout,
    this.drinking,
    this.smoking,
    this.starSign,
    this.religion,
  });

  factory AdvanceFilterRequestModel.fromJson(Map<String, dynamic> json) => AdvanceFilterRequestModel(
    relationshipGoal: json["relationship_goal"] == null ? [] : List<String>.from(json["relationship_goal"]!.map((x) => x)),
    interests: json["interests"] == null ? [] : List<String>.from(json["interests"]!.map((x) => x)),
    minHeight: json["min_height"],
    maxHeight: json["max_height"],
    workout: json["workout"],
    drinking: json["drinking"],
    smoking: json["smoking"],
    starSign: json["star_sign"],
    religion: json["religion"],
  );

  Map<String, dynamic> toJson() => {
    "relationship_goal": relationshipGoal == null ? [] : List<dynamic>.from(relationshipGoal!.map((x) => x)),
    "interests": interests == null ? [] : List<dynamic>.from(interests!.map((x) => x)),
    "min_height": minHeight,
    "max_height": maxHeight,
    "workout": workout,
    "drinking": drinking,
    "smoking": smoking,
    "star_sign": starSign,
    "religion": religion,
  };
}