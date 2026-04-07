import 'dart:developer';

import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/utils/api_constants/api_constants.dart';
import 'package:seer_app/utils/constants/enum.dart';

class HomeRepo {
  final NetworkApiServices _apiService = NetworkApiServices();
  Future<ApiResponse> getActiveBids(MapSD queryParams) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getActiveBids,
      method: HttpMethod.get,
      includeHeaders: true,
      queryParams: queryParams,
    );
    log(response.toString());
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> getActiveBidsDetails(String id) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getActiveBidsDetails,
      method: HttpMethod.get,
      includeHeaders: true,
      id: id,
    );
    log(response.toString());
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> placeBid(MapSD data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.placeBid,
      method: HttpMethod.post,
      includeHeaders: true,
      body: data,
    );
    log(response.toString());
    return ApiResponse.fromJson(response, (d) => d);
  }
}













