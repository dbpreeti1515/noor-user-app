import 'dart:developer';
import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';

import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/utils/api_constants/api_constants.dart';
import 'package:seer_app/utils/constants/enum.dart';

class ProfileRepository {
  final NetworkApiServices _apiService = NetworkApiServices();

  Future<ApiResponse> updateProfile(
    Map<String, String> data, {
    XFile? profilePicture,
  }) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getProfileEndpoint,
      method: HttpMethod.patch,
      body: data,
      files: profilePicture != null
          ? {
              ApiParams.key.profilePicture: File(profilePicture.path),
            }
          : null,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> changePassword({
    required Map<String, String> data,
  }) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.updatePassword,
      method: HttpMethod.put,
      body: data,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> logout(Map<String, String> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.logoutEndpoint,
      method: HttpMethod.put, // Changed to PUT as per Postman
      body: data,
      includeHeaders: true, // Requires auth headers usually
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> getProfile() async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getProfileEndpoint,
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> helpSupport(Map<String, dynamic> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.helpSupport,
      method: HttpMethod.post,
      body: data,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  // ------------- CMS Content -------------
  Future<ApiResponse> getCmsContent(String slug) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: "${ApiConstants.endPoints.cmsContent}/$slug",
      method: HttpMethod.get,
      includeHeaders: false,
    );
    log("cmsssssssss ${response.toString()}");
    return ApiResponse.fromJson(response, (d) => d);
  }

  //------------- Update Language -------------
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
}

















