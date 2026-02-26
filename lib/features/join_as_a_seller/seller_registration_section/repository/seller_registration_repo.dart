import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/features/join_as_a_seller/seller_registration_section/models/seller_profile_model.dart';
import 'package:seer_app/utils/Api%20Constants/api_constants.dart';
import 'package:seer_app/utils/constants/enum.dart';

class SellerRegistrationRepo {
  final NetworkApiServices _services = NetworkApiServices();

  Future<ApiResponse> sellerRegistration(MapSD body, {MapSD? files}) async {
    final response = await _services.sendHttpRequest(
      endpoints: ApiConstants.endPoints.sellerRegistration,
      method: HttpMethod.post,
      body: body,
      files: files,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse<SellerProfileModel>> getSellerProfile() async {
    final response = await _services.sendHttpRequest(
      endpoints: ApiConstants.endPoints.sellerProfile,
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(
      response,
      (d) => SellerProfileModel.fromJson(d as Map<String, dynamic>),
    );
  }
}
