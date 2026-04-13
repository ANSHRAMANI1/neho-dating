

import 'dart:convert';

MessageSendResponseModel messageSendResponseModelFromJson(String str) => MessageSendResponseModel.fromJson(json.decode(str));

String messageSendResponseModelToJson(MessageSendResponseModel data) => json.encode(data.toJson());

class MessageSendResponseModel {
  String? messageId;
  String? conversationId;
  String? senderId;
  String? senderName;
  String? senderPhotoUrl;
  String? messageType;
  String? messageText;
  List<dynamic>? attachments;
  String? replyTo;
  List<dynamic>? reactions;
  bool? isDeletedForEveryone;
  bool? isEdited;
  String? editedAt;
  String? sentAt;
  String? deliveredAt;
  String? readAt;
  bool? isSentByMe;
  bool? isDeletedForMe;

  MessageSendResponseModel({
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

  factory MessageSendResponseModel.fromJson(Map<String, dynamic> json) => MessageSendResponseModel(
    messageId: json["message_id"],
    conversationId: json["conversation_id"],
    senderId: json["sender_id"],
    senderName: json["sender_name"],
    senderPhotoUrl: json["sender_photo_url"],
    messageType: json["message_type"],
    messageText: json["message_text"],
    attachments: json["attachments"] == null ? [] : List<dynamic>.from(json["attachments"]!.map((x) => x)),
    replyTo: json["reply_to"],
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
    "attachments": attachments == null ? [] : List<dynamic>.from(attachments!.map((x) => x)),
    "reply_to": replyTo,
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
