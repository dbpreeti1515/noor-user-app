import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/utils/api_constants/api_constants.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';

import 'package:seer_app/utils/constants/enum.dart';

class SellerChatRepo {
  final NetworkApiServices _services = NetworkApiServices();

  Future<ApiResponse> getSellerChatList() async {
    final response = await _services.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getMarketChat,
      method: HttpMethod.get,
      queryParams: {ApiParams.key.role: "seller"},
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> getAllMessages(String conversationId) async {
    final response = await _services.sendHttpRequest(
      endpoints:
          "${ApiConstants.endPoints.getSellerChat}/$conversationId/messages",
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> sendSellerMessages({
    required String conversationId,
    required MapSD body,
  }) async {
    final response = await _services.sendHttpRequest(
      endpoints:
          "${ApiConstants.endPoints.getSellerChat}/$conversationId/message",
      method: HttpMethod.post,
      includeHeaders: true,
      body: body,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }
}









