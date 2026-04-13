// // To parse this JSON data, do
// //
// //     final profileForVerifyResponseModel = profileForVerifyResponseModelFromJson(jsonString);
//
// import 'dart:convert';
//
// ProfileForVerifyResponseModel profileForVerifyResponseModelFromJson(String str) => ProfileForVerifyResponseModel.fromJson(json.decode(str));
//
// String profileForVerifyResponseModelToJson(ProfileForVerifyResponseModel data) => json.encode(data.toJson());
//
// class ProfileForVerifyResponseModel {
//   String? message;
//   int? statusCode;
//   bool? success;
//   VerificationResult? verificationResult;
//
//   ProfileForVerifyResponseModel({
//     this.message,
//     this.statusCode,
//     this.success,
//     this.verificationResult,
//   });
//
//   factory ProfileForVerifyResponseModel.fromJson(Map<String, dynamic> json) => ProfileForVerifyResponseModel(
//     message: json["message"],
//     statusCode: json["status_code"],
//     success: json["success"],
//     verificationResult: json["verification_result"] == null ? null : VerificationResult.fromJson(json["verification_result"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "message": message,
//     "status_code": statusCode,
//     "success": success,
//     "verification_result": verificationResult?.toJson(),
//   };
// }
//
// class VerificationResult {
//   String? confidence;
//   double? confidenceScore;
//   bool? isSamePerson;
//   String? matchedPhotoUrl;
//   String? reason;
//
//   VerificationResult({
//     this.confidence,
//     this.confidenceScore,
//     this.isSamePerson,
//     this.matchedPhotoUrl,
//     this.reason,
//   });
//
//   factory VerificationResult.fromJson(Map<String, dynamic> json) => VerificationResult(
//     confidence: json["confidence"],
//     confidenceScore: json["confidence_score"]?.toDouble(),
//     isSamePerson: json["is_same_person"],
//     matchedPhotoUrl: json["matched_photo_url"],
//     reason: json["reason"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "confidence": confidence,
//     "confidence_score": confidenceScore,
//     "is_same_person": isSamePerson,
//     "matched_photo_url": matchedPhotoUrl,
//     "reason": reason,
//   };
// }
class VerificationEvent {
  final int step;
  final int progress;
  final String message;
  final String status;
  final Map<String, dynamic>? result;

  VerificationEvent({
    required this.step,
    required this.progress,
    required this.message,
    required this.status,
    this.result,
  });

  factory VerificationEvent.fromJson(Map<String, dynamic> json) {
    return VerificationEvent(
      step: json['step'] ?? 0,
      progress: json['progress'] ?? 0,
      message: json['message'] ?? '',
      status: json['status'] ?? '',
      result: json['result'],
    );
  }
}