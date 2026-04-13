// To parse this JSON data, do
//
//     final getNotificationResponseModel = getNotificationResponseModelFromJson(jsonString);

import 'dart:convert';

GetNotificationResponseModel getNotificationResponseModelFromJson(String str) => GetNotificationResponseModel.fromJson(json.decode(str));

String getNotificationResponseModelToJson(GetNotificationResponseModel data) => json.encode(data.toJson());

class GetNotificationResponseModel {
  List<Notification>? notifications;
  int? totalCount;
  int? unreadCount;
  bool? hasMore;
  String? nextCursor;

  GetNotificationResponseModel({
    this.notifications,
    this.totalCount,
    this.unreadCount,
    this.hasMore,
    this.nextCursor,
  });

  factory GetNotificationResponseModel.fromJson(Map<String, dynamic> json) => GetNotificationResponseModel(
    notifications: json["notifications"] == null ? [] : List<Notification>.from(json["notifications"]!.map((x) => Notification.fromJson(x))),
    totalCount: json["total_count"],
    unreadCount: json["unread_count"],
    hasMore: json["has_more"],
    nextCursor: json["next_cursor"],
  );

  Map<String, dynamic> toJson() => {
    "notifications": notifications == null ? [] : List<dynamic>.from(notifications!.map((x) => x.toJson())),
    "total_count": totalCount,
    "unread_count": unreadCount,
    "has_more": hasMore,
    "next_cursor": nextCursor,
  };
}

class Notification {
  String? notificationSentId;
  String? notificationType;
  String? title;
  String? subtitle;
  String? body;
  bool? isRead;
  bool? isDeleted;
  String? createdAt;
  String? senderUserId;
  String? redirectionType;
  String? redirectionId;
  Data? data;

  Notification({
    this.notificationSentId,
    this.notificationType,
    this.title,
    this.subtitle,
    this.body,
    this.isRead,
    this.isDeleted,
    this.createdAt,
    this.senderUserId,
    this.redirectionType,
    this.redirectionId,
    this.data,
  });

  factory Notification.fromJson(Map<String, dynamic> json) => Notification(
    notificationSentId: json["notification_sent_id"],
    notificationType: json["notification_type"],
    title: json["title"],
    subtitle: json["subtitle"],
    body: json["body"],
    isRead: json["is_read"],
    isDeleted: json["is_deleted"],
    createdAt: json["created_at"],
    senderUserId: json["sender_user_id"],
    redirectionType: json["redirection_type"],
    redirectionId: json["redirection_id"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "notification_sent_id": notificationSentId,
    "notification_type": notificationType,
    "title": title,
    "subtitle": subtitle,
    "body": body,
    "is_read": isRead,
    "is_deleted": isDeleted,
    "created_at": createdAt,
    "sender_user_id": senderUserId,
    "redirection_type": redirectionType,
    "redirection_id": redirectionId,
    "data": data?.toJson(),
  };
}

class Data {
  Data();

  factory Data.fromJson(Map<String, dynamic> json) => Data(
  );

  Map<String, dynamic> toJson() => {
  };
}
