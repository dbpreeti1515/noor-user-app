import 'dart:developer';
import 'package:seer_app/utils/api_constants/api_constants.dart';
import 'package:seer_app/utils/constants/enum.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';

class AuthRepository {
  final NetworkApiServices _apiService = NetworkApiServices();

  Future<ApiResponse> login(Map<String, String> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.loginEndpoint,
      method: HttpMethod.post,
      body: data,
      includeHeaders: false,
    );
    log(response.toString());
    return ApiResponse.fromJson(response, (d) => d);
  }

  //---------------------------------signup repo--------------------------------

  Future<ApiResponse> register(Map<String, dynamic> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.registerEndpoint,
      method: HttpMethod.post,
      body: data,
      includeHeaders: false,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> forgotPassword(Map<String, String> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.forgotPasswordEndpoint,
      method: HttpMethod.post,
      body: data,
      includeHeaders: false,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> resendTOP(Map<String, String> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.resendOtp,
      method: HttpMethod.post,
      body: data,
      includeHeaders: false,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> verifyOtp(Map<String, String> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.verifyOtpEndpoint,
      method: HttpMethod.post,
      body: data,
      includeHeaders: false,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> resetPassword(Map<String, String> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.resetPasswordEndpoint,
      method: HttpMethod.post,
      body: data,
      includeHeaders: false,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> refreshToken(Map<String, String> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.resetPasswordEndpoint,
      method: HttpMethod.post,
      body: data,
      includeHeaders: false,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> getProfile() async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getCurrentUser,
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> logout(MapSS data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.logoutEndpoint,
      method: HttpMethod.put,
      body: data,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> getVehicleType() async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getVehicle,
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }
}













