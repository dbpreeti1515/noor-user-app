import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/utils/Api%20Constants/api_constants.dart';
import 'package:seer_app/utils/constants/enum.dart';

class MarketPlaceDashboardRepo {
  final NetworkApiServices _sevices = NetworkApiServices();

  Future<dynamic> getCategories() async {
    final response = await _sevices.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getCategories,
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<dynamic> getCategoryGroups() async {
    final response = await _sevices.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getCategoryGroups,
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }
}
