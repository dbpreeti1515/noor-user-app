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
      files: {"productImages": images},
    );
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

  //--------------------------Multipart Request Helper -----------------
  // Future<Map<String, dynamic>> _sendMultipartRequest({
  //   required String endpoints,
  //   required HttpMethod method,
  //   Map<String, dynamic>? body,
  //   Map<String, dynamic>? files,
  // }) async {
  //   final url = Uri.parse(ApiConstants.baseUrls.url + endpoints);
  //   final request = http.MultipartRequest(method.name.toUpperCase(), url);

  //   if (body != null) {
  //     body.forEach((key, value) {
  //       if (value != null) {
  //         request.fields[key] = value.toString();
  //       }
  //     });
  //   }

  //   if (files != null) {
  //     for (final entry in files.entries) {
  //       if (entry.value != null) {
  //         if (entry.value is List) {
  //           for (var file in entry.value) {
  //             request.files.add(
  //               await http.MultipartFile.fromPath(
  //                 entry.key,
  //                 file.path,
  //                 filename: file.path.split('/').last,
  //                 contentType: MediaType('image', 'jpeg'),
  //               ),
  //             );
  //           }
  //         } else {
  //           request.files.add(
  //             await http.MultipartFile.fromPath(
  //               entry.key,
  //               entry.value.path,
  //               filename: entry.value.path.split('/').last,
  //               contentType: MediaType('image', 'jpeg'),
  //             ),
  //           );
  //         }
  //       }
  //     }
  //   }

  //   final headers = await UserPreferences().getHeader();
  //   headers.remove('Content-Type');
  //   request.headers.addAll(headers);

  //   final streamResponse = await request.send();
  //   final response = await http.Response.fromStream(streamResponse);

  //   return _servies.handleApiResponse(response);
  // }
}
