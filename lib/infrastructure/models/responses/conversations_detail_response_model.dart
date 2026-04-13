
import 'dart:convert';

ConversationsDetailResponseModel conversationsDetailResponseModelFromJson(String str) => ConversationsDetailResponseModel.fromJson(json.decode(str));

String conversationsDetailResponseModelToJson(ConversationsDetailResponseModel data) => json.encode(data.toJson());

class ConversationsDetailResponseModel {
  String? id;
  String? conversationId;
  String? userId;
  String? otherUserId;
  String? otherUserName;
  String? otherUserUsername;
  String? otherUserPhotoUrl;
  bool? otherUserIsOnline;
  String? otherUserLastSeen;
  String? otherUserEmail;
  String? otherUserBio;
  String? lastMessageText;
  String? lastMessageType;
  String? lastMessageSenderId;
  String? lastMessageAt;
  List<Message>? messages;
  int? unreadCount;
  bool? isMuted;
  String? mutedUntil;
  bool? isBlocked;
  bool? blockedByMe;
  bool? isBlockedByOther;
  bool? isUnmatched;
  bool? isFavorite;
  bool? isPinned;
  int? sharedMediaCount;
  int? sharedDocsCount;
  int? sharedLinksCount;
  SharedMedia? sharedMedia;
  String? disappearingMessagesDuration;
  bool? otherUserIsVerified;
  String? lastReadMessageId;
  String? lastReadAt;
  String? clearedAt;
  String? createdAt;
  String? updatedAt;

  ConversationsDetailResponseModel({
    this.id,
    this.conversationId,
    this.userId,
    this.otherUserId,
    this.otherUserName,
    this.otherUserUsername,
    this.otherUserPhotoUrl,
    this.otherUserIsOnline,
    this.otherUserLastSeen,
    this.otherUserEmail,
    this.otherUserBio,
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
    this.isBlockedByOther,
    this.isUnmatched,
    this.isFavorite,
    this.isPinned,
    this.sharedMediaCount,
    this.sharedDocsCount,
    this.sharedLinksCount,
    this.sharedMedia,
    this.disappearingMessagesDuration,
    this.otherUserIsVerified,
    this.lastReadMessageId,
    this.lastReadAt,
    this.clearedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory ConversationsDetailResponseModel.fromJson(Map<String, dynamic> json) => ConversationsDetailResponseModel(
    id: json["_id"],
    conversationId: json["conversation_id"],
    userId: json["user_id"],
    otherUserId: json["other_user_id"],
    otherUserName: json["other_user_name"],
    otherUserUsername: json["other_user_username"],
    otherUserPhotoUrl: json["other_user_photo_url"],
    otherUserIsOnline: json["other_user_is_online"],
    otherUserLastSeen: json["other_user_last_seen"],
    otherUserEmail: json["other_user_email"],
    otherUserBio: json["other_user_bio"],
    lastMessageText: json["last_message_text"],
    lastMessageType: json["last_message_type"],
    lastMessageSenderId: json["last_message_sender_id"],
    lastMessageAt: json["last_message_at"],
    messages: json["messages"] == null ? [] : List<Message>.from(json["messages"]!.map((x) => Message.fromJson(x))),
    unreadCount: json["unread_count"],
    isMuted: json["is_muted"],
    mutedUntil: json["muted_until"],
    isBlocked: json["is_blocked"],
    blockedByMe: json["blocked_by_me"],
    isBlockedByOther: json["is_blocked_by_other"],
    isUnmatched: json["is_unmatched"],
    isFavorite: json["is_favorite"],
    isPinned: json["is_pinned"],
    sharedMediaCount: json["shared_media_count"],
    sharedDocsCount: json["shared_docs_count"],
    sharedLinksCount: json["shared_links_count"],
    sharedMedia: json["shared_media"] == null ? null : SharedMedia.fromJson(json["shared_media"]),
    disappearingMessagesDuration: json["disappearing_messages_duration"],
    otherUserIsVerified: json["other_user_is_verified"],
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
    "other_user_email": otherUserEmail,
    "other_user_bio": otherUserBio,
    "last_message_text": lastMessageText,
    "last_message_type": lastMessageType,
    "last_message_sender_id": lastMessageSenderId,
    "last_message_at": lastMessageAt,
    "messages": messages == null ? [] : List<dynamic>.from(messages!.map((x) => x.toJson())),
    "unread_count": unreadCount,
    "is_muted": isMuted,
    "muted_until": mutedUntil,
    "is_blocked": isBlocked,
    "blocked_by_me": blockedByMe,
    "is_blocked_by_other": isBlockedByOther,
    "is_unmatched": isUnmatched,
    "is_favorite": isFavorite,
    "is_pinned": isPinned,
    "shared_media_count": sharedMediaCount,
    "shared_docs_count": sharedDocsCount,
    "shared_links_count": sharedLinksCount,
    "shared_media": sharedMedia?.toJson(),
    "disappearing_messages_duration": disappearingMessagesDuration,
    "other_user_is_verified": otherUserIsVerified,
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

class SharedMedia {
  List<MediaItem>? media;
  List<DocItem>? docs;
  List<LinkItem>? links; // Links array is empty in your response, keeping as dynamic

  SharedMedia({
    this.media,
    this.docs,
    this.links,
  });

  factory SharedMedia.fromJson(Map<String, dynamic> json) => SharedMedia(
    media: json["media"] == null ? [] : List<MediaItem>.from(json["media"]!.map((x) => MediaItem.fromJson(x))),
    docs: json["docs"] == null ? [] : List<DocItem>.from(json["docs"]!.map((x) => DocItem.fromJson(x))),
    // ✅ NEW
    links: json["links"] == null
        ? []
        : List<LinkItem>.from(json["links"]!.map((x) => LinkItem.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "media": media == null ? [] : List<dynamic>.from(media!.map((x) => x.toJson())),
    "docs": docs == null ? [] : List<dynamic>.from(docs!.map((x) => x.toJson())),
    // ✅ NEW
    "links": links == null ? [] : List<dynamic>.from(links!.map((x) => x.toJson())),
  };
}

// ✅ NEW CLASS - MediaItem
class MediaItem {
  String? messageId;
  String? conversationId;
  String? senderId;
  String? senderName;
  String? senderPhotoUrl;
  String? fileUrl;
  String? fileName;
  String? fileType;
  int? fileSize;
  bool? isUser;
  bool? isSentByMe;
  String? sentAt;
  String? createdAt;
  String? updatedAt;
  String? messageType;

  MediaItem({
    this.messageId,
    this.conversationId,
    this.senderId,
    this.senderName,
    this.senderPhotoUrl,
    this.fileUrl,
    this.fileName,
    this.fileType,
    this.fileSize,
    this.isUser,
    this.isSentByMe,
    this.sentAt,
    this.createdAt,
    this.updatedAt,
    this.messageType,
  });

  factory MediaItem.fromJson(Map<String, dynamic> json) => MediaItem(
    messageId: json["message_id"],
    conversationId: json["conversation_id"],
    senderId: json["sender_id"],
    senderName: json["sender_name"],
    senderPhotoUrl: json["sender_photo_url"],
    fileUrl: json["file_url"],
    fileName: json["file_name"],
    fileType: json["file_type"],
    fileSize: json["file_size"],
    isUser: json["is_user"],
    isSentByMe: json["is_sent_by_me"],
    sentAt: json["sent_at"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
    messageType: json["message_type"],
  );

  Map<String, dynamic> toJson() => {
    "message_id": messageId,
    "conversation_id": conversationId,
    "sender_id": senderId,
    "sender_name": senderName,
    "sender_photo_url": senderPhotoUrl,
    "file_url": fileUrl,
    "file_name": fileName,
    "file_type": fileType,
    "file_size": fileSize,
    "is_user": isUser,
    "is_sent_by_me": isSentByMe,
    "sent_at": sentAt,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "message_type": messageType,
  };
}

// ✅ NEW CLASS - DocItem
class DocItem {
  String? messageId;
  String? conversationId;
  String? senderId;
  String? senderName;
  String? senderPhotoUrl;
  String? fileUrl;
  String? fileName;
  String? fileType;
  int? fileSize;
  bool? isUser;
  bool? isSentByMe;
  String? sentAt;
  String? createdAt;
  String? updatedAt;
  String? messageType;

  DocItem({
    this.messageId,
    this.conversationId,
    this.senderId,
    this.senderName,
    this.senderPhotoUrl,
    this.fileUrl,
    this.fileName,
    this.fileType,
    this.fileSize,
    this.isUser,
    this.isSentByMe,
    this.sentAt,
    this.createdAt,
    this.updatedAt,
    this.messageType,
  });

  factory DocItem.fromJson(Map<String, dynamic> json) => DocItem(
    messageId: json["message_id"],
    conversationId: json["conversation_id"],
    senderId: json["sender_id"],
    senderName: json["sender_name"],
    senderPhotoUrl: json["sender_photo_url"],
    fileUrl: json["file_url"],
    fileName: json["file_name"],
    fileType: json["file_type"],
    fileSize: json["file_size"],
    isUser: json["is_user"],
    isSentByMe: json["is_sent_by_me"],
    sentAt: json["sent_at"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
    messageType: json["message_type"],
  );

  Map<String, dynamic> toJson() => {
    "message_id": messageId,
    "conversation_id": conversationId,
    "sender_id": senderId,
    "sender_name": senderName,
    "sender_photo_url": senderPhotoUrl,
    "file_url": fileUrl,
    "file_name": fileName,
    "file_type": fileType,
    "file_size": fileSize,
    "is_user": isUser,
    "is_sent_by_me": isSentByMe,
    "sent_at": sentAt,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "message_type": messageType,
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
}// ✅ NEW CLASS - LinkItem
class LinkItem {
  String? messageId;
  String? conversationId;
  String? senderId;
  String? senderName;
  String? senderPhotoUrl;
  String? messageType;
  String? messageText;
  List<String>? urls;
  bool? isUser;
  bool? isSentByMe;
  String? sentAt;
  String? createdAt;
  String? updatedAt;

  LinkItem({
    this.messageId,
    this.conversationId,
    this.senderId,
    this.senderName,
    this.senderPhotoUrl,
    this.messageType,
    this.messageText,
    this.urls,
    this.isUser,
    this.isSentByMe,
    this.sentAt,
    this.createdAt,
    this.updatedAt,
  });

  factory LinkItem.fromJson(Map<String, dynamic> json) => LinkItem(
    messageId: json["message_id"],
    conversationId: json["conversation_id"],
    senderId: json["sender_id"],
    senderName: json["sender_name"],
    senderPhotoUrl: json["sender_photo_url"],
    messageType: json["message_type"],
    messageText: json["message_text"],
    urls: json["urls"] == null
        ? []
        : List<String>.from(json["urls"]!.map((x) => x.toString())),
    isUser: json["is_user"],
    isSentByMe: json["is_sent_by_me"],
    sentAt: json["sent_at"],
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
    "urls": urls == null ? [] : List<dynamic>.from(urls!.map((x) => x)),
    "is_user": isUser,
    "is_sent_by_me": isSentByMe,
    "sent_at": sentAt,
    "created_at": createdAt,
    "updated_at": updatedAt,
  };
}