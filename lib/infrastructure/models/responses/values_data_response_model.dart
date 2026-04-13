// To parse this JSON data, do
//
//     final valuesDataResponseModel = valuesDataResponseModelFromJson(jsonString);

import 'dart:convert';

ValuesDataResponseModel valuesDataResponseModelFromJson(String str) => ValuesDataResponseModel.fromJson(json.decode(str));

String valuesDataResponseModelToJson(ValuesDataResponseModel data) => json.encode(data.toJson());

class ValuesDataResponseModel {
  List<String>? values;
  int? total;
  int? maxSelection;

  ValuesDataResponseModel({
    this.values,
    this.total,
    this.maxSelection,
  });

  factory ValuesDataResponseModel.fromJson(Map<String, dynamic> json) => ValuesDataResponseModel(
    values: json["values"] == null ? [] : List<String>.from(json["values"]!.map((x) => x)),
    total: json["total"],
    maxSelection: json["max_selection"],
  );

  Map<String, dynamic> toJson() => {
    "values": values == null ? [] : List<dynamic>.from(values!.map((x) => x)),
    "total": total,
    "max_selection": maxSelection,
  };
}
