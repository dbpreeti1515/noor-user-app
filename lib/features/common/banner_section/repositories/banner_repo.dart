import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/utils/api_constants/api_constants.dart';
import 'package:seer_app/utils/constants/enum.dart';

class BannerRepo {
  final NetworkApiServices _apiService = NetworkApiServices();

  Future<ApiResponse<dynamic>> getBanners() async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getBanners,
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse<dynamic>.fromJson(response, (d) => d);
  }
}







