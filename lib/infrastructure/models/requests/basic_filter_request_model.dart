import 'dart:convert';

BasicFilterRequestModel basicFilterRequestModelFromJson(String str) => BasicFilterRequestModel.fromJson(json.decode(str));

String basicFilterRequestModelToJson(BasicFilterRequestModel data) => json.encode(data.toJson());

class BasicFilterRequestModel {
  List<String>? preferredMeetingGender;
  int? distance;
  int? minAge;
  int? maxAge;

  BasicFilterRequestModel({
    this.preferredMeetingGender,
    this.distance,
    this.minAge,
    this.maxAge,
  });

  factory BasicFilterRequestModel.fromJson(Map<String, dynamic> json) => BasicFilterRequestModel(
    preferredMeetingGender: json["preferred_meeting_gender"] == null ? [] : List<String>.from(json["preferred_meeting_gender"]!.map((x) => x)),
    distance: json["distance"],
    minAge: json["min_age"],
    maxAge: json["max_age"],
  );

  Map<String, dynamic> toJson() => {
    "preferred_meeting_gender": preferredMeetingGender == null ? [] : List<dynamic>.from(preferredMeetingGender!.map((x) => x)),
    "distance": distance,
    "min_age": minAge,
    "max_age": maxAge,
  };
}