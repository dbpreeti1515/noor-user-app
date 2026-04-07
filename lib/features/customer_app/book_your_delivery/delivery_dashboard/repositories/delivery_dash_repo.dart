import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/utils/api_constants/api_constants.dart';
import 'package:seer_app/utils/constants/enum.dart';

class DeliveryDashRepo {
  final NetworkApiServices _services = NetworkApiServices();

  Future<ApiResponse> getVehicleTypes() async {
    final response = await _services.sendHttpRequest(
      endpoints: ApiConstants.endPoints.vehicleTypes,
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> createTrip({required Map<String, dynamic> body}) async {
    final response = await _services.sendHttpRequest(
      endpoints: ApiConstants.endPoints.createTrip,
      method: HttpMethod.post,
      includeHeaders: true,
      body: body,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> getOrderTypes() async {
    final response = await _services.sendHttpRequest(
      endpoints: ApiConstants.endPoints.orderType,
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> getTripDetails({String? tripId}) async {
    final response = await _services.sendHttpRequest(
      endpoints:
          tripId != null && tripId.isNotEmpty
              ? "customer/trip"
              : ApiConstants.endPoints.getTripDetails,
      id: tripId,
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  // Fetch driver/bidder details by bid ID
  // URL: customer/trip/trip-bidder/:bidId
  Future<ApiResponse> getBidderDetail(String bidId) async {
    final response = await _services.sendHttpRequest(
      endpoints: "${ApiConstants.endPoints.getBidderDetail}/$bidId",
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> cancelTrip({
    required String id,
    Map<String, dynamic>? body,
  }) async {
    final response = await _services.sendHttpRequest(
      endpoints: "${ApiConstants.endPoints.cancelTrip}/$id",
      method: HttpMethod.put,
      includeHeaders: true,
      body: body,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> acceptBid(String bidId) async {
    final response = await _services.sendHttpRequest(
      endpoints: "${ApiConstants.endPoints.acceptBid}/$bidId",
      method: HttpMethod.put,
      includeHeaders: true,
    );

    return ApiResponse.fromJson(response, (d) => d);
  }
}









