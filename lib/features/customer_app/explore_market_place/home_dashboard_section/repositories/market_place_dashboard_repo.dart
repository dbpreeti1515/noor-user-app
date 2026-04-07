import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/utils/api_constants/api_constants.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/constants/enum.dart';

import 'package:seer_app/features/common/common_models/get_product_list_model.dart';

class MarketPlaceDashboardRepo {
  final NetworkApiServices _sevices = NetworkApiServices();

  //-----------------categoty on home page-------

  Future<dynamic> getCategories() async {
    final response = await _sevices.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getCategories,
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  //--------------get all product -------

  Future<GetProductList> getProductList({
    required int page,
    required int limit,
    String? search,
    String? categoryId,
    String? subCategoryId,
  }) async {
    final response = await _sevices.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getProductsList,
      method: HttpMethod.get,
      includeHeaders: true,
      queryParams: {
        ApiParams.key.page: page.toString(),
        ApiParams.key.limit: limit.toString(),
        if (search != null && search.isNotEmpty) ApiParams.key.search: search,
        if (categoryId != null && categoryId.isNotEmpty)
          ApiParams.key.categoryId: categoryId,
        if (subCategoryId != null && subCategoryId.isNotEmpty)
          ApiParams.key.subCategoryId: subCategoryId,
      },
    );
    return GetProductList.fromJson(response);
  }

  //--------------get product detail--------

  Future<dynamic> getProductDetail({required String id}) async {
    final response = await _sevices.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getProductDetail,
      method: HttpMethod.get,
      id: id,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  //--------------get category group--------

  Future<dynamic> getCategoryGroups() async {
    final response = await _sevices.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getCategoryGroups,
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  //--------------get sub category--------

  Future<dynamic> getSubCategories({
    required String id,
    int? page,
    int? limit,
  }) async {
    final response = await _sevices.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getSubCategories,
      method: HttpMethod.get,
      id: id,
      includeHeaders: true,
      queryParams: {
        if (page != null) ApiParams.key.page: page.toString(),
        if (limit != null) ApiParams.key.limit: limit.toString(),
      },
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  //--------------buy product--------

  Future<dynamic> buyProduct(MapSD body) async {
    final response = await _sevices.sendHttpRequest(
      endpoints: ApiConstants.endPoints.buyProduct,
      method: HttpMethod.post,
      body: body,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }
}









