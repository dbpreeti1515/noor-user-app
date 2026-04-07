import 'dart:developer';
import 'dart:io';
import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/utils/api_constants/api_constants.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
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
    log("imageggggggggggggggggggggggg â˜ â˜ â˜ â˜ â˜ â˜ â˜ â˜ â˜ â˜ â˜ â˜ â˜ â˜ ðŸ‘»â˜ â˜ : $response");
    return ApiResponse.fromJson(response, (d) => d);
  }

  //--------------------------get product api -----------------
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
    List<File>? newImages,
    List<String>? oldImages,
    bool sendOldImages = false,
  }) async {
    final Map<String, dynamic> updatedBody = Map.from(body);
    final Map<String, dynamic> files = {};

    if (sendOldImages) {
      if (oldImages == null || oldImages.isEmpty) {
        updatedBody[ApiParams.key.oldImages] = '';
      } else {
        files[ApiParams.key.oldImages] = oldImages;
      }
    }

    if (newImages != null && newImages.isNotEmpty) {
      files[ApiParams.key.productImages] = newImages;
    }

    final response = await _servies.sendHttpRequest(
      endpoints: '${ApiConstants.endPoints.updateProduct}/$productId',
      method: HttpMethod.patch,
      body: updatedBody,
      includeHeaders: true,
      files: files.isNotEmpty ? files : null,
    );
    log("update product response:ðŸ˜ŽðŸ˜ŽðŸ˜ŽðŸ˜ŽðŸ˜ŽðŸ˜ŽðŸ˜ŽðŸ˜ŽðŸ˜ŽðŸ˜ŽðŸ˜ŽðŸ˜Ž $response");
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









