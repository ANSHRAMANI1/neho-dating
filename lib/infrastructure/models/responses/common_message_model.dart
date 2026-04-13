// import 'dart:convert';
//
// List<Message> messageListFromJson(List<dynamic>? json) =>
//     json == null ? [] : List<Message>.from(json.map((x) => Message.fromJson(x)));
//
// List<Map<String, dynamic>> messageListToJson(List<Message>? data) =>
//     data == null ? [] : List<Map<String, dynamic>>.from(data.map((x) => x.toJson()));
//
// class Message {
//   String? messageId;
//   String? conversationId;
//   String? senderId;
//   String? senderName;
//   String? senderPhotoUrl;
//   String? messageType;
//   String? messageText;
//   List<dynamic>? attachments;
//   String? replyTo;
//   bool? isDeleted;
//   bool? isEdited;
//   String? createdAt;
//   String? updatedAt;
//
//   Message({
//     this.messageId,
//     this.conversationId,
//     this.senderId,
//     this.senderName,
//     this.senderPhotoUrl,
//     this.messageType,
//     this.messageText,
//     this.attachments,
//     this.replyTo,
//     this.isDeleted,
//     this.isEdited,
//     this.createdAt,
//     this.updatedAt,
//   });
//
//   factory Message.fromJson(Map<String, dynamic> json) {
//     return Message(
//       messageId: json["message_id"],
//       conversationId: json["conversation_id"],
//       senderId: json["sender_id"],
//       senderName: json["sender_name"],
//       senderPhotoUrl: json["sender_photo_url"],
//       messageType: json["message_type"],
//       messageText: json["message_text"],
//       attachments: json["attachments"] == null
//           ? []
//           : List<dynamic>.from(json["attachments"]),
//       replyTo: json["reply_to"],
//       isDeleted: json["is_deleted"],
//       isEdited: json["is_edited"],
//       createdAt: json["created_at"],
//       updatedAt: json["updated_at"],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       "message_id": messageId,
//       "conversation_id": conversationId,
//       "sender_id": senderId,
//       "sender_name": senderName,
//       "sender_photo_url": senderPhotoUrl,
//       "message_type": messageType,
//       "message_text": messageText,
//       "attachments": attachments ?? [],
//       "reply_to": replyTo,
//       "is_deleted": isDeleted,
//       "is_edited": isEdited,
//       "created_at": createdAt,
//       "updated_at": updatedAt,
//     };
//   }
//
//   /// 🔥 Helper getters (optional but useful)
//   bool get isText => messageType == "text";
//   bool get isImage => messageType == "image";
//   bool get isVideo => messageType == "video";
//   bool get isFile => messageType == "file";
//   bool get isAudio => messageType == "audio";
// }


List<Message> messageListFromJson(List<dynamic>? json) =>
    json == null ? [] : List<Message>.from(json.map((x) => Message.fromJson(x)));

List<Map<String, dynamic>> messageListToJson(List<Message>? data) =>
    data == null ? [] : List<Map<String, dynamic>>.from(data.map((x) => x.toJson()));

class Message {
  String? messageId;
  String? conversationId;
  String? senderId;
  String? senderName;
  String? senderPhotoUrl;
  String? messageType;
  String? messageText;
  List<dynamic>? attachments;

  /// 🔥 FIX: replyTo is a Message object, NOT String
  ReplyTo? replyTo;

  bool? isDeleted;
  bool? isEdited;
  String? createdAt;
  String? updatedAt;

  Message({
    this.messageId,
    this.conversationId,
    this.senderId,
    this.senderName,
    this.senderPhotoUrl,
    this.messageType,
    this.messageText,
    this.attachments,
    this.replyTo,
    this.isDeleted,
    this.isEdited,
    this.createdAt,
    this.updatedAt,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      messageId: json["message_id"],
      conversationId: json["conversation_id"],
      senderId: json["sender_id"],
      senderName: json["sender_name"],
      senderPhotoUrl: json["sender_photo_url"],
      messageType: json["message_type"],
      messageText: json["message_text"],
      attachments: json["attachments"] == null
          ? []
          : List<dynamic>.from(json["attachments"]),

      /// 🔥 SAFE PARSING
      replyTo: json["reply_to"] != null
          ? ReplyTo.fromJson(json["reply_to"])
          : null,

      isDeleted: json["is_deleted"],
      isEdited: json["is_edited"],
      createdAt: json["created_at"],
      updatedAt: json["updated_at"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "message_id": messageId,
      "conversation_id": conversationId,
      "sender_id": senderId,
      "sender_name": senderName,
      "sender_photo_url": senderPhotoUrl,
      "message_type": messageType,
      "message_text": messageText,
      "attachments": attachments ?? [],

      /// 🔥 SAFE SERIALIZATION
      "reply_to": replyTo?.toJson(),

      "is_deleted": isDeleted,
      "is_edited": isEdited,
      "created_at": createdAt,
      "updated_at": updatedAt,
    };
  }

  /// 🔥 Helper getters
  bool get isText => messageType == "text";
  bool get isImage => messageType == "image";
  bool get isVideo => messageType == "video";
  bool get isFile => messageType == "file";
  bool get isAudio => messageType == "audio";
}
class ReplyTo {
  String? messageId;
  String? messageText;

  ReplyTo({
    this.messageId,
    this.messageText,
  });

  factory ReplyTo.fromJson(Map<String, dynamic> json) {
    return ReplyTo(
      messageId: json['message_id'],
      messageText: json['message_text'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message_id': messageId,
      'message_text': messageText,
    };
  }
}
