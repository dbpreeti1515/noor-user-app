import 'dart:developer';

import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/utils/Api%20Constants/api_constants.dart';

import '../../../utils/constants/enum.dart';

class ProfileRepo {
  final NetworkApiServices _apiService = NetworkApiServices();

  Future<ApiResponse> getCurrentUser() async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getCurrentUser,
      method: HttpMethod.get,
      includeHeaders: true,
    );
    log(response.toString());
    return ApiResponse.fromJson(response, (d) => d);
  }

  // ------------- Update Profile -------------
  Future<ApiResponse> updateProfile(
    Map<String, String> data, {
    Map<String, dynamic>? files,
  }) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getCurrentUser,
      method: HttpMethod.patch,
      body: data,
      files: files,
      includeHeaders: true,
    );
    log(response.toString());
    return ApiResponse.fromJson(response, (d) => d);
  }

  // ------------- Update Password -------------
  Future<ApiResponse> updatePassword(Map<String, String> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.updatePassword,
      method: HttpMethod.patch,
      body: data,
      includeHeaders: true,
    );
    log(response.toString());
    return ApiResponse.fromJson(response, (d) => d);
  }

  // ------------- Get Notification -------------
  Future<ApiResponse> getNotificationSettings() async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getNotificationSettings,
      method: HttpMethod.get,
      includeHeaders: true,
    );
    log(response.toString());
    return ApiResponse.fromJson(response, (d) => d);
  }

  // ------------- Update Notification -------------
  Future<ApiResponse> updateNotificationSettings(Map<String, bool> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getNotificationSettings,
      method: HttpMethod.patch,
      body: data,
      includeHeaders: true,
    );
    log(response.toString());
    return ApiResponse.fromJson(response, (d) => d);
  }
}
