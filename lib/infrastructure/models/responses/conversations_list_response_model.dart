// To parse this JSON data, do
//
//     final conversationsListResponseModel = conversationsListResponseModelFromJson(jsonString);

import 'dart:convert';

import 'common_message_model.dart';

ConversationsListResponseModel conversationsListResponseModelFromJson(String str) => ConversationsListResponseModel.fromJson(json.decode(str));

String conversationsListResponseModelToJson(ConversationsListResponseModel data) => json.encode(data.toJson());

class ConversationsListResponseModel {
  int? total;
  bool? hasMore;
  String? nextCursor;
  List<Conversation>? conversations;

  ConversationsListResponseModel({
    this.total,
    this.hasMore,
    this.nextCursor,
    this.conversations,
  });

  factory ConversationsListResponseModel.fromJson(Map<String, dynamic> json) => ConversationsListResponseModel(
    total: json["total"],
    hasMore: json["has_more"],
    nextCursor: json["next_cursor"],
    conversations: json["conversations"] == null ? [] : List<Conversation>.from(json["conversations"]!.map((x) => Conversation.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "total": total,
    "has_more": hasMore,
    "next_cursor": nextCursor,
    "conversations": conversations == null ? [] : List<dynamic>.from(conversations!.map((x) => x.toJson())),
  };
}

class Conversation {
  String? id;
  String? conversationId;
  String? userId;
  String? otherUserId;
  String? otherUserName;
  String? otherUserUsername;
  String? otherUserPhotoUrl;
  bool? otherUserIsOnline;
  String? otherUserLastSeen;
  bool? otherUserIsVerified;
  String? lastMessageText;
  MessageType? lastMessageType;
  String? lastMessageSenderId;
  String? lastMessageAt;
  List<Message>? messages;
  int? unreadCount;
  bool? isMuted;
  String? mutedUntil;
  bool? isBlocked;
  bool? blockedByMe;
  bool? isUnmatched;
  bool? isFavorite;
  bool? isPinned;
  String? lastReadMessageId;
  String? lastReadAt;
  String? clearedAt;
  String? createdAt;
  String? updatedAt;

  Conversation({
    this.id,
    this.conversationId,
    this.userId,
    this.otherUserId,
    this.otherUserName,
    this.otherUserUsername,
    this.otherUserPhotoUrl,
    this.otherUserIsOnline,
    this.otherUserLastSeen,
    this.otherUserIsVerified,
    this.lastMessageText,
    this.lastMessageType,
    this.lastMessageSenderId,
    this.lastMessageAt,
    this.messages,
    this.unreadCount,
    this.isMuted,
    this.mutedUntil,
    this.isBlocked,
    this.blockedByMe,
    this.isUnmatched,
    this.isFavorite,
    this.isPinned,
    this.lastReadMessageId,
    this.lastReadAt,
    this.clearedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory Conversation.fromJson(Map<String, dynamic> json) => Conversation(
    id: json["_id"],
    conversationId: json["conversation_id"],
    userId: json["user_id"],
    otherUserId: json["other_user_id"],
    otherUserName: json["other_user_name"],
    otherUserUsername: json["other_user_username"],
    otherUserPhotoUrl: json["other_user_photo_url"],
    otherUserIsOnline: json["other_user_is_online"],
    otherUserLastSeen: json["other_user_last_seen"],
    otherUserIsVerified: json["other_user_is_verified"],
    lastMessageText: json["last_message_text"],
    lastMessageType: messageTypeValues.map[json["last_message_type"]]!,
    lastMessageSenderId: json["last_message_sender_id"],
    lastMessageAt: json["last_message_at"],
    messages: json["messages"] == null ? [] : List<Message>.from(json["messages"]!.map((x) => Message.fromJson(x))),
    unreadCount: json["unread_count"],
    isMuted: json["is_muted"],
    mutedUntil: json["muted_until"],
    isBlocked: json["is_blocked"],
    blockedByMe: json["blocked_by_me"],
    isUnmatched: json["is_unmatched"],
    isFavorite: json["is_favorite"],
    isPinned: json["is_pinned"],
    lastReadMessageId: json["last_read_message_id"],
    lastReadAt: json["last_read_at"],
    clearedAt: json["cleared_at"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "conversation_id": conversationId,
    "user_id": userId,
    "other_user_id": otherUserId,
    "other_user_name": otherUserName,
    "other_user_username": otherUserUsername,
    "other_user_photo_url": otherUserPhotoUrl,
    "other_user_is_online": otherUserIsOnline,
    "other_user_last_seen": otherUserLastSeen,
    "other_user_is_verified": otherUserIsVerified,
    "last_message_text": lastMessageText,
    "last_message_type": messageTypeValues.reverse[lastMessageType],
    "last_message_sender_id": lastMessageSenderId,
    "last_message_at": lastMessageAt,
    "messages": messages == null ? [] : List<dynamic>.from(messages!.map((x) => x.toJson())),
    "unread_count": unreadCount,
    "is_muted": isMuted,
    "muted_until": mutedUntil,
    "is_blocked": isBlocked,
    "blocked_by_me": blockedByMe,
    "is_unmatched": isUnmatched,
    "is_favorite": isFavorite,
    "is_pinned": isPinned,
    "last_read_message_id": lastReadMessageId,
    "last_read_at": lastReadAt,
    "cleared_at": clearedAt,
    "created_at": createdAt,
    "updated_at": updatedAt,
  };
}

enum MessageType {
  file,
  text
}

final messageTypeValues = EnumValues({
  "file": MessageType.file,
  "text": MessageType.text
});

// class Message {
//   String? messageId;
//   String? conversationId;
//   String? senderId;
//   String? senderName;
//   String? senderPhotoUrl;
//   MessageType? messageType;
//   String? messageText;
//   List<Attachment>? attachments;
//   dynamic replyTo;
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
//   factory Message.fromJson(Map<String, dynamic> json) => Message(
//     messageId: json["message_id"],
//     conversationId: json["conversation_id"],
//     senderId: json["sender_id"],
//     senderName: json["sender_name"],
//     senderPhotoUrl: json["sender_photo_url"],
//     messageType: messageTypeValues.map[json["message_type"]]!,
//     messageText: json["message_text"],
//     attachments: json["attachments"] == null ? [] : List<Attachment>.from(json["attachments"]!.map((x) => Attachment.fromJson(x))),
//     replyTo: json["reply_to"],
//     isDeleted: json["is_deleted"],
//     isEdited: json["is_edited"],
//     createdAt: json["created_at"],
//     updatedAt: json["updated_at"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "message_id": messageId,
//     "conversation_id": conversationId,
//     "sender_id": senderId,
//     "sender_name": senderName,
//     "sender_photo_url": senderPhotoUrl,
//     "message_type": messageTypeValues.reverse[messageType],
//     "message_text": messageText,
//     "attachments": attachments == null ? [] : List<dynamic>.from(attachments!.map((x) => x.toJson())),
//     "reply_to": replyTo,
//     "is_deleted": isDeleted,
//     "is_edited": isEdited,
//     "created_at": createdAt,
//     "updated_at": updatedAt,
//   };
// }

class Attachment {
  String? fileUrl;
  String? fileName;
  String? fileType;
  int? fileSize;
  dynamic thumbnailUrl;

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

class ReplyToClass {
  String? messageId;
  String? messageText;

  ReplyToClass({
    this.messageId,
    this.messageText,
  });

  factory ReplyToClass.fromJson(Map<String, dynamic> json) => ReplyToClass(
    messageId: json["message_id"],
    messageText: json["message_text"],
  );

  Map<String, dynamic> toJson() => {
    "message_id": messageId,
    "message_text": messageText,
  };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
