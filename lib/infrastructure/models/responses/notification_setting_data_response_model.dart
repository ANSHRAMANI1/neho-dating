
import 'dart:convert';

NotificationSettingDataResponseModel notificationSettingDataResponseModelFromJson(String str) => NotificationSettingDataResponseModel.fromJson(json.decode(str));

String notificationSettingDataResponseModelToJson(NotificationSettingDataResponseModel data) => json.encode(data.toJson());

class NotificationSettingDataResponseModel {
  List<NotificationSetting>? notificationSettings;

  NotificationSettingDataResponseModel({
    this.notificationSettings,
  });

  factory NotificationSettingDataResponseModel.fromJson(Map<String, dynamic> json) => NotificationSettingDataResponseModel(
    notificationSettings: json["notification_settings"] == null ? [] : List<NotificationSetting>.from(json["notification_settings"]!.map((x) => NotificationSetting.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "notification_settings": notificationSettings == null ? [] : List<dynamic>.from(notificationSettings!.map((x) => x.toJson())),
  };
}

class NotificationSetting {
  String? notificationId;
  String? name;
  Settings? settings;

  NotificationSetting({
    this.notificationId,
    this.name,
    this.settings,
  });

  factory NotificationSetting.fromJson(Map<String, dynamic> json) => NotificationSetting(
    notificationId: json["notification_id"],
    name: json["name"],
    settings: json["settings"] == null ? null : Settings.fromJson(json["settings"]),
  );

  Map<String, dynamic> toJson() => {
    "notification_id": notificationId,
    "name": name,
    "settings": settings?.toJson(),
  };
}

class Settings {
  bool? pushNotifications;
  bool? inAppNotifications;

  Settings({
    this.pushNotifications,
    this.inAppNotifications,
  });

  factory Settings.fromJson(Map<String, dynamic> json) => Settings(
    pushNotifications: json["push_notifications"],
    inAppNotifications: json["in_app_notifications"],
  );

  Map<String, dynamic> toJson() => {
    "push_notifications": pushNotifications,
    "in_app_notifications": inAppNotifications,
  };
}
