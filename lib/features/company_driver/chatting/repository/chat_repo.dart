import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/utils/api_constants/api_constants.dart';
import 'package:seer_app/utils/constants/enum.dart';

class ChatRepo {
  final NetworkApiServices _apiService = NetworkApiServices();

  ///--------------------3 in in--------------------

  Future<ApiResponse> getAllmessages({required String tripId}) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: "${ApiConstants.endPoints.getAllmessages}/$tripId",
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> sendTripChat({
    required String tripId,
    required MapSD body,
  }) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: "${ApiConstants.endPoints.sendMessage}/$tripId",
      method: HttpMethod.post,
      includeHeaders: true,
      body: body,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }
}















