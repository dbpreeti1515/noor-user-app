import 'dart:developer';

import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/utils/api_constants/api_constants.dart';
import 'package:seer_app/utils/constants/enum.dart';

class NotificationRepository {
  final NetworkApiServices _apiServices = NetworkApiServices();

  // ------------- Get Notification -------------
  Future<ApiResponse> getNotifications() async {
    final response = await _apiServices.sendHttpRequest(
      endpoints: ApiConstants.endPoints.notificationEndpoint,
      method: HttpMethod.get,
      includeHeaders: true,
    );
    log(response.toString());
    return ApiResponse.fromJson(response, (d) => d);
  }

  // ------------- Update Notification -------------
  Future<ApiResponse> updateNotificationSettings(Map<String, bool> data) async {
    final response = await _apiServices.sendHttpRequest(
      endpoints: ApiConstants.endPoints.notificationEndpoint,
      method: HttpMethod.patch,
      body: data,
      includeHeaders: true,
    );
    log(response.toString());
    return ApiResponse.fromJson(response, (d) => d);
  }
}




