// To parse this JSON data, do
//
//     final messagesListResponseModel = messagesListResponseModelFromJson(jsonString);

import 'dart:convert';

MessagesListResponseModel messagesListResponseModelFromJson(String str) => MessagesListResponseModel.fromJson(json.decode(str));

String messagesListResponseModelToJson(MessagesListResponseModel data) => json.encode(data.toJson());

class MessagesListResponseModel {
  int? total;
  List<Message>? messages;
  bool? hasMore;

  MessagesListResponseModel({
    this.total,
    this.messages,
    this.hasMore,
  });

  factory MessagesListResponseModel.fromJson(Map<String, dynamic> json) => MessagesListResponseModel(
    total: json["total"],
    messages: json["messages"] == null ? [] : List<Message>.from(json["messages"]!.map((x) => Message.fromJson(x))),
    hasMore: json["has_more"],
  );

  Map<String, dynamic> toJson() => {
    "total": total,
    "messages": messages == null ? [] : List<dynamic>.from(messages!.map((x) => x.toJson())),
    "has_more": hasMore,
  };
}

class Message {
  String? messageId;
  String? conversationId;
  String? senderId;
  String? senderName;
  String? senderPhotoUrl;
  String? messageType;
  String? messageText;
  List<Attachment>? attachments;
  ReplyTo? replyTo;

  List<dynamic>? reactions;
  bool? isDeletedForEveryone;
  bool? isEdited;
  String? editedAt;
  String? sentAt;
  String? deliveredAt;
  String? readAt;
  bool? isSentByMe;
  bool? isDeletedForMe;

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
    this.reactions,
    this.isDeletedForEveryone,
    this.isEdited,
    this.editedAt,
    this.sentAt,
    this.deliveredAt,
    this.readAt,
    this.isSentByMe,
    this.isDeletedForMe,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    messageId: json["message_id"],
    conversationId: json["conversation_id"],
    senderId: json["sender_id"],
    senderName: json["sender_name"],
    senderPhotoUrl: json["sender_photo_url"],
    messageType: json["message_type"],
    messageText: json["message_text"],
    attachments: json["attachments"] == null ? [] : List<Attachment>.from(json["attachments"]!.map((x) => Attachment.fromJson(x))),
    replyTo: json["reply_to"] != null
        ? ReplyTo.fromJson(json["reply_to"])
        : null,

    reactions: json["reactions"] == null ? [] : List<dynamic>.from(json["reactions"]!.map((x) => x)),
    isDeletedForEveryone: json["is_deleted_for_everyone"],
    isEdited: json["is_edited"],
    editedAt: json["edited_at"],
    sentAt: json["sent_at"],
    deliveredAt: json["delivered_at"],
    readAt: json["read_at"],
    isSentByMe: json["is_sent_by_me"],
    isDeletedForMe: json["is_deleted_for_me"],
  );

  Map<String, dynamic> toJson() => {
    "message_id": messageId,
    "conversation_id": conversationId,
    "sender_id": senderId,
    "sender_name": senderName,
    "sender_photo_url": senderPhotoUrl,
    "message_type": messageType,
    "message_text": messageText,
    "attachments": attachments == null ? [] : List<dynamic>.from(attachments!.map((x) => x.toJson())),
    "reply_to": replyTo?.toJson(),

    "reactions": reactions == null ? [] : List<dynamic>.from(reactions!.map((x) => x)),
    "is_deleted_for_everyone": isDeletedForEveryone,
    "is_edited": isEdited,
    "edited_at": editedAt,
    "sent_at": sentAt,
    "delivered_at": deliveredAt,
    "read_at": readAt,
    "is_sent_by_me": isSentByMe,
    "is_deleted_for_me": isDeletedForMe,
  };
}

class Attachment {
  String? fileUrl;
  String? fileName;
  String? fileType;
  int? fileSize;
  String? thumbnailUrl;

  Attachment({
    this.fileUrl,
    this.fileName,
    this.fileType,
    this.fileSize,
    this.thumbnailUrl,
  });

  factory Attachment.fromJson(Map<String, dynamic> json) => Attachment(
    fileUrl: json["file_url"],
    fileName: json["file_name"],
    fileType: json["file_type"],
    fileSize: json["file_size"],
    thumbnailUrl: json["thumbnail_url"],
  );

  Map<String, dynamic> toJson() => {
    "file_url": fileUrl,
    "file_name": fileName,
    "file_type": fileType,
    "file_size": fileSize,
    "thumbnail_url": thumbnailUrl,
  };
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
