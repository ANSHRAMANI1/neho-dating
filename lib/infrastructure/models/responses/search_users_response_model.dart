import 'dart:convert';

SearchUsersResponseModel searchUsersResponseModelFromJson(String str) => SearchUsersResponseModel.fromJson(json.decode(str));

String searchUsersResponseModelToJson(SearchUsersResponseModel data) => json.encode(data.toJson());

class SearchUsersResponseModel {
  int? totalResults;
  String? query;
  List<SearchUserModel>? users;
  String? message;

  SearchUsersResponseModel({
    this.totalResults,
    this.query,
    this.users,
    this.message,
  });

  factory SearchUsersResponseModel.fromJson(Map<String, dynamic> json) => SearchUsersResponseModel(
    totalResults: json["total_results"],
    query: json["query"],
    users: json["users"] == null ? [] : List<SearchUserModel>.from(json["users"]!.map((x) => SearchUserModel.fromJson(x))),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "total_results": totalResults,
    "query": query,
    "users": users == null ? [] : List<dynamic>.from(users!.map((x) => x.toJson())),
    "message": message,
  };
}

class SearchUserModel {
  String? userId;
  String? profilePicture;
  String? name;
  String? username;

  SearchUserModel({
    this.userId,
    this.profilePicture,
    this.name,
    this.username,
  });

  factory SearchUserModel.fromJson(Map<String, dynamic> json) => SearchUserModel(
    userId: json["user_id"],
    profilePicture: json["profile_picture"],
    name: json["name"],
    username: json["username"],
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "profile_picture": profilePicture,
    "name": name,
    "username": username,
  };
}
