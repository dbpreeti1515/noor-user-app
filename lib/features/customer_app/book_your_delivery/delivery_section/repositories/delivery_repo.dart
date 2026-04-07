import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/utils/api_constants/api_constants.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/constants/enum.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/models/delivery_model.dart';

class DeliveryRepo {
  final NetworkApiServices _services = NetworkApiServices();
  final UserPreferences prefs = UserPreferences();
  Future<ApiResponse<DelivertyStatusModel>> getDeliveryList(
    OrderStatus status, {
    required int page,
    required int limit,
  }) async {
    final response = await _services.sendHttpRequest(
      endpoints: ApiConstants.endPoints.deliveryList,
      method: HttpMethod.get,
      includeHeaders: true,
      queryParams: {
        ApiParams.key.status: status.name,
        ApiParams.key.limit: limit,
        ApiParams.key.page: page,
      },
    );
    return ApiResponse.fromJson(
      response,
      (d) => DelivertyStatusModel.fromJson(response),
    );
  }

  Future<ApiResponse> getOrderDetail(String id) async {
    final response = await _services.sendHttpRequest(
      endpoints: ApiConstants.endPoints.orderDetail,
      method: HttpMethod.get,
      includeHeaders: true,
      id: id,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> feedback({
    required String tripId,
    // required String userId,
    required MapSD body,
  }) async {
    final response = await _services.sendHttpRequest(
      endpoints: "${ApiConstants.endPoints.driverRating}/$tripId",
      method: HttpMethod.post,
      includeHeaders: true,
      body: body,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> getTripChat({required String tripId}) async {
    final response = await _services.sendHttpRequest(
      endpoints: "${ApiConstants.endPoints.sendTripChat}/$tripId",
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> sendTripChat({
    required String tripId,
    required MapSD body,
  }) async {
    final response = await _services.sendHttpRequest(
      endpoints: "${ApiConstants.endPoints.sendTripChat}/$tripId",
      method: HttpMethod.post,
      includeHeaders: true,
      body: body,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }
}









