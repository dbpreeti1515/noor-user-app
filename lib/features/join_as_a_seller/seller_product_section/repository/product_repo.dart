import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/utils/Api%20Constants/api_constants.dart';
import 'package:seer_app/utils/constants/enum.dart';

class ProductRepo {
  final NetworkApiServices _servies = NetworkApiServices();
  Future<ApiResponse> getProducts() async {
    final response = await _servies.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getProducts,
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }
}
