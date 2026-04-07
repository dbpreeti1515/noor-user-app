import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/utils/api_constants/api_constants.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/constants/enum.dart';

class ChatRepo {
  final NetworkApiServices _services = NetworkApiServices();

  // ************************** Market Chat List *************************
  Future<ApiResponse> getMarketPlaceChatList() async {
    final response = await _services.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getMarketChat,
      method: HttpMethod.get,
      includeHeaders: true,
      queryParams: {ApiParams.key.role: "buyer"},
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> getAllMessages(String id) async {
    final response = await _services.sendHttpRequest(
      endpoints: "${ApiConstants.endPoints.getAllMessages}/$id/messages",
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> sendMessage({
    required String id,
    required MapSD body,
  }) async {
    final response = await _services.sendHttpRequest(
      endpoints: "${ApiConstants.endPoints.getAllMessages}/$id/message",
      method: HttpMethod.post,
      includeHeaders: true,
      body: body,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }
}









