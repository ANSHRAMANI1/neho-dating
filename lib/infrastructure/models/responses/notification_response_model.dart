import 'dart:convert';

NotificationResponseModel notificationResponseModelFromJson(String str) => NotificationResponseModel.fromJson(json.decode(str));

String notificationResponseModelToJson(NotificationResponseModel data) => json.encode(data.toJson());

class NotificationResponseModel {
  List<NotificationData>? notificationList;

  NotificationResponseModel({
    this.notificationList,
  });

  factory NotificationResponseModel.fromJson(Map<String, dynamic> json) => NotificationResponseModel(
    notificationList: json["notification_list"] == null ? [] : List<NotificationData>.from(json["notification_list"]!.map((x) => NotificationData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "notification_list": notificationList == null ? [] : List<dynamic>.from(notificationList!.map((x) => x.toJson())),
  };
}

class NotificationData {
  String? title;
  String? desc;
  String? type;
  String? date;
  bool? read;

  NotificationData({
    this.title,
    this.desc,
    this.type,
    this.date,
    this.read,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) => NotificationData(
    title: json["title"],
    desc: json["desc"],
    type: json["type"],
    date: json["date"],
    read: json["read"],
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "desc": desc,
    "type": type,
    "date": date,
    "read": read,
  };
}
