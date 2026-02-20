import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/data/datasources/local/user_prefrence.dart';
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
  // Uses a raw MultipartRequest to support multiple oldImages fields
  // (same key repeated per API spec) without modifying NetworkApiServices.
  Future<ApiResponse> updateProduct({
    required String productId,
    required Map<String, dynamic> body,
    List<File>? newImages,
    List<String>? oldImages,
    bool sendOldImages = false,
  }) async {
    final url = Uri.parse(
      '${ApiConstants.baseUrls.url}${ApiConstants.endPoints.addProduct}/$productId',
    );

    final request = http.MultipartRequest('PATCH', url);

    // Add auth headers
    final headers = await UserPreferences().getHeader();
    headers.remove('Content-Type');
    request.headers.addAll(headers);

    // Add basic text fields
    body.forEach((k, v) {
      request.fields[k] = v.toString();
    });

    // Add oldImages as separate form-data parts (one per URL)
    if (sendOldImages) {
      if (oldImages == null || oldImages.isEmpty) {
        // API rule: send empty string to clear all images
        request.fields[ApiParams.key.oldImages] = '';
      } else {
        for (final imageUrl in oldImages) {
          request.files.add(
            http.MultipartFile.fromString(ApiParams.key.oldImages, imageUrl),
          );
        }
      }
    }

    // Add new image files
    if (newImages != null && newImages.isNotEmpty) {
      for (final file in newImages) {
        request.files.add(
          await http.MultipartFile.fromPath(
            ApiParams.key.productImages,
            file.path,
            filename: file.path.split('/').last,
            contentType: MediaType('image', 'jpeg'),
          ),
        );
      }
    }

    final stream = await request.send().timeout(
      NetworkApiServices.defaultTimeout,
    );
    final response = await http.Response.fromStream(stream);
    print("update product response:😎😎😎😎😎😎😎😎😎😎😎😎 ${response.body}");
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    return ApiResponse.fromJson(decoded, (d) => d);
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
