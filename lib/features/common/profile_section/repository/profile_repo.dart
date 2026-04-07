import 'dart:developer';
import 'package:image_picker/image_picker.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/utils/api_constants/api_constants.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/constants/enum.dart';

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
    XFile? profilePicture,
  }) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getCurrentUser,
      method: HttpMethod.patch,
      body: data,
      files:
          profilePicture != null
              ? {ApiParams.key.profilePicture: profilePicture}
              : null,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  // ------------- Update Seller Profile -------------
  Future<ApiResponse> updateSellerProfile(
    Map<String, String> data, {
    Map<String, XFile>? files,
  }) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.updateSellerProfile,
      method: HttpMethod.patch,
      body: data,
      files: files,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  // ------------- Update Password -------------
  Future<ApiResponse> updatePassword(Map<String, String> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.updatePassword,
      method: HttpMethod.put,
      body: data,
      includeHeaders: true,
    );
    log(response.toString());
    return ApiResponse.fromJson(response, (d) => d);
  }

  // ------------- Get Notification -------------
  Future<ApiResponse> getNotifications() async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.notificationSetting,
      method: HttpMethod.get,
      includeHeaders: true,
    );
    log(response.toString());
    return ApiResponse.fromJson(response, (d) => d);
  }

  // ------------- Update Notification -------------
  Future<ApiResponse> updateNotificationSettings(Map<String, bool> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.notificationSetting,
      method: HttpMethod.patch,
      body: data,
      includeHeaders: true,
    );
    log(response.toString());
    return ApiResponse.fromJson(response, (d) => d);
  }

  // ------------- Help Support -------------
  Future<ApiResponse> helpSupport(MapSS data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.helpAndSupport,
      method: HttpMethod.post,
      body: data,
      includeHeaders: true,
    );
    log(response.toString());
    return ApiResponse.fromJson(response, (d) => d);
  }

  // ------------- CMS Content -------------
  Future<ApiResponse> getCmsContent(String slug) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: "${ApiConstants.endPoints.cmsContent}/$slug",
      method: HttpMethod.get,
      includeHeaders: false,
    );
    log(response.toString());
    return ApiResponse.fromJson(response, (d) => d);
  }

  // ------------- Update Language -------------
  Future<ApiResponse> updateLanguage(Map<String, String> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.updateLanguage,
      method: HttpMethod.patch,
      body: data,
      includeHeaders: true,
    );
    log(response.toString());
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> getDashboard() async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.dashboard,
      method: HttpMethod.get,
      includeHeaders: true,
    );
    log(response.toString());
    return ApiResponse.fromJson(response, (d) => d);
  }
}
