import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:neho_app/infrastructure/commons/constants/apis/api_constant.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

@pragma('vm:entry-point')
class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: APIConstant.baseUrl,
      connectTimeout: Duration(seconds: 30),
      receiveTimeout: Duration(seconds: 30),
    ),
  );

  Future<void> _setAuthHeader() async {
    final token = await SharedPreferenceService.getAuthToken;
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  Future<Map<String, dynamic>> get(String endpoint) async {
    try {
      await _setAuthHeader();
      final response = await _dio.get(endpoint);
      return response.data;
    } on DioException catch (e) {
      log("❌ API GET Error: ${e.message}");
      rethrow;
    }
  }

  Future<Map<String, dynamic>> post(
    String endpoint, {
    Map<String, dynamic>? data,
  }) async {
    try {
      await _setAuthHeader();
      final response = await _dio.post(endpoint, data: data);
      return response.data;
    } on DioException catch (e) {
      log("❌ API POST Error: ${e.message}");
      rethrow;
    }
  }

  Future<Map<String, dynamic>> put(
    String endpoint, {
    Map<String, dynamic>? data,
  }) async {
    try {
      await _setAuthHeader();
      final response = await _dio.put(endpoint, data: data);
      return response.data;
    } on DioException catch (e) {
      log("❌ API PUT Error: ${e.message}");
      rethrow;
    }
  }

  Future<Map<String, dynamic>> delete(String endpoint) async {
    try {
      await _setAuthHeader();
      final response = await _dio.delete(endpoint);
      return response.data;
    } on DioException catch (e) {
      log("❌ API DELETE Error: ${e.message}");
      rethrow;
    }
  }
  // ✅ Call Token Generation
  Future<Map<String, dynamic>> generateAgoraToken({
    required String conversationId,
    required String matchedUserId,
    required String callType,
  }) async {
    try {
      final response = await post(
        '/calls/generate-token',
        data: {
          'conversation_id': conversationId,
          'matched_user_id': matchedUserId,
          'call_type': callType,
          // 'expiration_time_seconds': 3600 // Optional, default is 1 hour
        },
      );
      
      if (response['data'] != null) {
        return response['data'];
      }
      // Depending on backend structure, data might be directly in response or in 'data' field
      // The screenshot shows "Response" fields, implying they might return directly or wrapped.
      // Adjusting to fallback if needed, but usually it's in data.
      return response; 
    } catch (e) {
      log("❌ Generate Token Error: $e");
      rethrow;
    }
  }
}
