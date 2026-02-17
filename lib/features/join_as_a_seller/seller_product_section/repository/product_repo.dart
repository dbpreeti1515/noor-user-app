import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/utils/Api%20Constants/api_constants.dart';
import 'package:seer_app/utils/Api%20Constants/api_params.dart';
import 'package:seer_app/utils/constants/enum.dart';

class ProductRepo {
  final NetworkApiServices _servies = NetworkApiServices();

  //--------------------------add product api ----------------
  Future<ApiResponse> addProduct({
    required Map<String, dynamic> body,
    required List<dynamic> images,
  }) async {
    final response = await _servies.sendHttpRequest(
      endpoints: ApiConstants.endPoints.addProduct,
      method: HttpMethod.post,
      body: body,
      includeHeaders: true,
      files: {ApiParams.key.productImages: images},
    );
    print("imageggggggggggggggggggggggg ☠☠☠☠☠☠☠☠☠☠☠☠☠☠👻☠☠: $response");
    return ApiResponse.fromJson(response, (d) => d);
  }

  //--------------------------get priduct api -----------------
  Future<ApiResponse> getProducts(int? page, int? limit) async {
    final response = await _servies.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getProducts,
      method: HttpMethod.get,
      includeHeaders: true,
      queryParams: {
        ApiParams.key.page: page.toString(),
        ApiParams.key.limit: limit.toString(),
      },
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  //--------------------------update product api ----------------
  Future<ApiResponse> updateProduct({
    required String productId,
    required Map<String, dynamic> body,
    List<dynamic>? images,
  }) async {
    final response = await _servies.sendHttpRequest(
      endpoints: "${ApiConstants.endPoints.addProduct}/$productId",
      method: HttpMethod.patch,
      body: body,
      includeHeaders: true,
      files:
          (images != null && images.isNotEmpty)
              ? {ApiParams.key.productImages: images}
              : null,
    );
    print("update product response:😎😎😎😎😎😎😎😎😎😎😎😎 $response");
    return ApiResponse.fromJson(response, (d) => d);
  }

  //--------------------------delete product api ----------------
  Future<ApiResponse> deleteProduct({required String productId}) async {
    final response = await _servies.sendHttpRequest(
      endpoints: "${ApiConstants.endPoints.addProduct}/$productId",
      method: HttpMethod.delete,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }
}
