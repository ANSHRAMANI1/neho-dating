

import 'dart:convert';

StartConversationResponseModel startConversationResponseModelFromJson(String str) => StartConversationResponseModel.fromJson(json.decode(str));

String startConversationResponseModelToJson(StartConversationResponseModel data) => json.encode(data.toJson());

class StartConversationResponseModel {
  String? id;
  String? conversationId;
  String? userId;
  String? otherUserId;
  String? otherUserName;
  String? otherUserUsername;
  String? otherUserPhotoUrl;
  bool? otherUserIsOnline;
  String? otherUserLastSeen;
  String? lastMessageText;
  String? lastMessageType;
  String? lastMessageSenderId;
  String? lastMessageAt;
  List<Message>? messages;
  int? unreadCount;
  bool? isMuted;
  String? mutedUntil;
  bool? isBlocked;
  bool? isUnmatched;
  bool? isFavorite;
  bool? isPinned;
  String? lastReadMessageId;
  String? lastReadAt;
  String? clearedAt;
  String? createdAt;
  String? updatedAt;

  StartConversationResponseModel({
    this.id,
    this.conversationId,
    this.userId,
    this.otherUserId,
    this.otherUserName,
    this.otherUserUsername,
    this.otherUserPhotoUrl,
    this.otherUserIsOnline,
    this.otherUserLastSeen,
    this.lastMessageText,
    this.lastMessageType,
    this.lastMessageSenderId,
    this.lastMessageAt,
    this.messages,
    this.unreadCount,
    this.isMuted,
    this.mutedUntil,
    this.isBlocked,
    this.isUnmatched,
    this.isFavorite,
    this.isPinned,
    this.lastReadMessageId,
    this.lastReadAt,
    this.clearedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory StartConversationResponseModel.fromJson(Map<String, dynamic> json) => StartConversationResponseModel(
    id: json["_id"],
    conversationId: json["conversation_id"],
    userId: json["user_id"],
    otherUserId: json["other_user_id"],
    otherUserName: json["other_user_name"],
    otherUserUsername: json["other_user_username"],
    otherUserPhotoUrl: json["other_user_photo_url"],
    otherUserIsOnline: json["other_user_is_online"],
    otherUserLastSeen: json["other_user_last_seen"],
    lastMessageText: json["last_message_text"],
    lastMessageType: json["last_message_type"],
    lastMessageSenderId: json["last_message_sender_id"],
    lastMessageAt: json["last_message_at"],
    messages: json["messages"] == null ? [] : List<Message>.from(json["messages"]!.map((x) => Message.fromJson(x))),
    unreadCount: json["unread_count"],
    isMuted: json["is_muted"],
    mutedUntil: json["muted_until"],
    isBlocked: json["is_blocked"],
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
    "last_message_text": lastMessageText,
    "last_message_type": lastMessageType,
    "last_message_sender_id": lastMessageSenderId,
    "last_message_at": lastMessageAt,
    "messages": messages == null ? [] : List<dynamic>.from(messages!.map((x) => x.toJson())),
    "unread_count": unreadCount,
    "is_muted": isMuted,
    "muted_until": mutedUntil,
    "is_blocked": isBlocked,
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

class Message {
  String? messageId;
  String? conversationId;
  String? senderId;
  String? senderName;
  String? senderPhotoUrl;
  String? messageType;
  String? messageText;
  List<dynamic>? attachments;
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

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    messageId: json["message_id"],
    conversationId: json["conversation_id"],
    senderId: json["sender_id"],
    senderName: json["sender_name"],
    senderPhotoUrl: json["sender_photo_url"],
    messageType: json["message_type"],
    messageText: json["message_text"],
    attachments: json["attachments"] == null ? [] : List<dynamic>.from(json["attachments"]!.map((x) => x)),
    replyTo: json["reply_to"] != null
        ? ReplyTo.fromJson(json["reply_to"])
        : null,
    // replyTo: json["reply_to"],
    isDeleted: json["is_deleted"],
    isEdited: json["is_edited"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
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
    "reply_to": replyTo?.toJson(),
    // "reply_to": replyTo,
    "is_deleted": isDeleted,
    "is_edited": isEdited,
    "created_at": createdAt,
    "updated_at": updatedAt,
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