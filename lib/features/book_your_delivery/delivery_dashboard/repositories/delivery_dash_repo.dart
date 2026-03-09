import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/utils/Api%20Constants/api_constants.dart';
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

  Future<ApiResponse> getTripDetails({required String tripId}) async {
    final response = await _services.sendHttpRequest(
      endpoints: "${ApiConstants.endPoints.getTripDetails}$tripId",
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }
}
