// Call state enum
// Call state enum
enum CallStatus {
  idle,
  initiating,
  ringing,
  connecting,
  connected,
  ended,
  failed,
  rejected,
  missed,
  busy,
  cancelled,
}

// Call type enum
enum CallType {
  audio,
  video,
}

// Call data model
class CallData {
  final String callId;
  final String channelName;
  final String rtcToken;
  final String? rtmToken;
  final List<String>? fcmTokens;
  
  CallData({
    required this.callId,
    required this.channelName,
    required this.rtcToken,
    this.rtmToken,
    this.fcmTokens,
  });
  
  factory CallData.fromJson(Map<String, dynamic> json) {
    return CallData(
      callId: json['call_id'] ?? json['channel_name'] ?? '',
      channelName: json['channel_name'] ?? '',
      rtcToken: json['token'] ?? json['rtc_token'] ?? '',
      rtmToken: json['rtm_token'],
      fcmTokens: json['fcm_tokens'] != null 
          ? List<String>.from(json['fcm_tokens'])
          : null,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'call_id': callId,
      'channel_name': channelName,
      'rtc_token': rtcToken,
      'rtm_token': rtmToken,
      'fcm_tokens': fcmTokens,
    };
  }
}

// RTM message types
class RTMMessageType {
  static const String callInvite = 'call_invite';
  static const String callAccept = 'call_accept';
  static const String callReject = 'call_reject';
  static const String callCancel = 'call_cancel';
  static const String callEnd = 'call_end';
  static const String callBusy = 'call_busy';
}

// Call invite message model
class CallInviteMessage {
  final String type;
  final String callId;
  final String callerId;
  final String callerName;
  final String callerImage;
  final String callType;
  final String channelName;
  final String rtcToken;
  
  CallInviteMessage({
    this.type = RTMMessageType.callInvite,
    required this.callId,
    required this.callerId,
    required this.callerName,
    required this.callerImage,
    required this.callType,
    required this.channelName,
    required this.rtcToken,
  });
  
  factory CallInviteMessage.fromJson(Map<String, dynamic> json) {
    return CallInviteMessage(
      type: json['type'] ?? RTMMessageType.callInvite,
      callId: json['call_id'] ?? '',
      callerId: json['caller_id'] ?? '',
      callerName: json['caller_name'] ?? 'Unknown',
      callerImage: json['caller_image'] ?? '',
      callType: json['call_type'] ?? 'audio',
      channelName: json['channel_name'] ?? '',
      rtcToken: json['rtc_token'] ?? '',
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'call_id': callId,
      'caller_id': callerId,
      'caller_name': callerName,
      'caller_image': callerImage,
      'call_type': callType,
      'channel_name': channelName,
      'rtc_token': rtcToken,
    };
  }
}

// Call response message model
class CallResponseMessage {
  final String type;
  final String callId;
  final String? reason;
  
  CallResponseMessage({
    required this.type,
    required this.callId,
    this.reason,
  });
  
  factory CallResponseMessage.fromJson(Map<String, dynamic> json) {
    return CallResponseMessage(
      type: json['type'] ?? '',
      callId: json['call_id'] ?? '',
      reason: json['reason'],
    );
  }
  
  Map<String, dynamic> toJson() {
    final map = {
      'type': type,
      'call_id': callId,
    };
    if (reason != null) {
      map['reason'] = reason!;
    }
    return map;
  }
}
