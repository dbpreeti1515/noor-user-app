// ignore_for_file: unrelated_type_equality_checks

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:seer_app/features/customer_app/authentication/repositories/auth_repository.dart';
import 'package:seer_app/utils/api_constants/api_constants.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/constants/enum.dart';
import '../local/user_preference.dart';
import '../../exceptions/app_exception.dart';

typedef MapSD = Map<String, dynamic>;
typedef MapSS = Map<String, String>;

class NetworkApiServices {
  static const Duration defaultTimeout = Duration(minutes: 1);

  /// Offline queue callback
  Future<MapSD> Function({
    required Uri url,
    required HttpMethod method,
    MapSD? body,
    MapSD? queryParams,
    MapSD? files,
    String? id,
    bool includeHeaders,
    bool showToastOnError,
  })?
  onQueueRequest;

  static NetworkApiServices? _globalInstance;

  static void setGlobalInstance(NetworkApiServices instance) {
    _globalInstance = instance;
  }

  factory NetworkApiServices() {
    return _globalInstance ?? NetworkApiServices._internal();
  }

  NetworkApiServices._internal();

  // =====================================================
  // MAIN REQUEST METHOD
  // =====================================================
  Future<MapSD> sendHttpRequest({
    required String endpoints,
    required HttpMethod method,
    MapSD? body,
    MapSD? queryParams,
    MapSD? files,
    String? id,
    bool includeHeaders = false,
    bool showToastOnError = false,
  }) async {
    final connectivityResult = await Connectivity().checkConnectivity();

    final Uri baseUrl = Uri.parse(ApiConstants.baseUrls.url + endpoints);

    if (connectivityResult == ConnectivityResult.none) {
      if (onQueueRequest != null) {
        debugPrint("ðŸ“¦ Offline â†’ Queued request");
        return onQueueRequest!(
          url: baseUrl,
          method: method,
          body: body,
          queryParams: queryParams,
          files: files,
          id: id,
          includeHeaders: includeHeaders,
          showToastOnError: showToastOnError,
        );
      }
      throw FetchDataException("No Internet Connection");
    }

    if (includeHeaders) {
      final token = await UserPreferences().getAccessToken();
      if (token == null || token.isEmpty) {
        return {
          "status": false,
          "message": "Please Login For Continue",
          "data": null,
        };
      }
    }

    // Add language parameter
    final language = await UserPreferences().getLanguage();
    MapSD activeQueryParams = queryParams != null ? Map.from(queryParams) : {};
    activeQueryParams['lng'] = language;

    final Uri finalUrl = _buildUrl(baseUrl, id, activeQueryParams);

    try {
      if (files != null && files.isNotEmpty) {
        return await _sendMultipartRequest(
          url: finalUrl,
          method: method,
          body: body,
          files: files,
          includeHeaders: includeHeaders,
        );
      } else {
        return await _sendRegularRequest(
          url: finalUrl,
          method: method,
          body: body,
          includeHeaders: includeHeaders,
          showToastOnError: showToastOnError,
        );
      }
    } on SocketException {
      Fluttertoast.showToast(msg: "No Internet Connection");
      throw FetchDataException("No Internet Connection");
    } on TimeoutException {
      Fluttertoast.showToast(msg: "Request Timeout");
      throw FetchDataException("Request Timeout");
    }
  }

  // =====================================================
  // URL BUILDER
  // =====================================================
  Uri _buildUrl(Uri url, String? id, MapSD? queryParams) {
    if (id != null && id.isNotEmpty) {
      url = url.replace(path: '${url.path}/$id');
    }
    if (queryParams != null && queryParams.isNotEmpty) {
      // Uri.replace queryParameters expects Map<String, dynamic> where values are String or Iterable<String>
      final stringParams = queryParams.map((key, value) {
        if (value is Iterable) {
          return MapEntry(key, value.map((v) => v.toString()).toList());
        }
        return MapEntry(key, value?.toString());
      });
      url = url.replace(queryParameters: stringParams);
    }
    return url;
  }

  // =====================================================
  // REGULAR JSON REQUEST
  // =====================================================
  Future<MapSD> _sendRegularRequest({
    required Uri url,
    required HttpMethod method,
    MapSD? body,
    bool includeHeaders = false,
    bool showToastOnError = false,
  }) async {
    final request = http.Request(method.name.toUpperCase(), url);

    if (body != null) {
      request.body = jsonEncode(body);
      request.headers['Content-Type'] = 'application/json';
    }

    if (includeHeaders) {
      request.headers.addAll(await UserPreferences().getHeader());
    } else {
      request.headers['Accept'] = 'application/json';
    }

    final response = await _sendAndHandleRequest(request);
    return handleApiResponse(response, showToastOnError: showToastOnError);
  }

  // =====================================================
  // MULTIPART REQUEST
  // =====================================================
  Future<MapSD> _sendMultipartRequest({
    required Uri url,
    required HttpMethod method,
    MapSD? body,
    required MapSD files,
    bool includeHeaders = false,
  }) async {
    final request = http.MultipartRequest(method.name.toUpperCase(), url);

    if (body != null) {
      body.forEach((k, v) => request.fields[k] = v.toString());
    }

    for (final entry in files.entries) {
      if (entry.value != null) {
        if (entry.value is List) {
          for (var file in entry.value) {
            if (file is String) {
              request.files.add(http.MultipartFile.fromString(entry.key, file));
            } else {
              request.files.add(
                await http.MultipartFile.fromPath(
                  entry.key,
                  file.path,
                  filename: file.path.split('/').last,
                  contentType: MediaType('image', 'jpeg'),
                ),
              );
            }
          }
        } else if (entry.value is String) {
          request.files.add(
            http.MultipartFile.fromString(entry.key, entry.value as String),
          );
        } else {
          request.files.add(
            await http.MultipartFile.fromPath(
              entry.key,
              entry.value.path,
              filename: entry.value.path.split('/').last,
              contentType: MediaType('image', 'jpeg'),
            ),
          );
        }
      }
    }

    if (includeHeaders) {
      final headers = await UserPreferences().getHeader();
      headers.remove('Content-Type');
      request.headers.addAll(headers);
    }

    final response = await _sendAndHandleRequest(request);
    return handleApiResponse(response);
  }

  // =====================================================
  // SEND REQUEST + TOKEN REFRESH
  // =====================================================
  bool _isRefreshingToken = false;

  Future<http.Response> _sendAndHandleRequest(http.BaseRequest request) async {
    final stream = await request.send().timeout(defaultTimeout);
    http.Response response = await http.Response.fromStream(stream);

    if (response.statusCode == 401 && !_isRefreshingToken) {
      _isRefreshingToken = true;
      final success = await _refreshToken();
      _isRefreshingToken = false;

      if (success) {
        final retryRequest = await _cloneRequestWithNewToken(request);
        final retryStream = await retryRequest.send().timeout(defaultTimeout);
        return http.Response.fromStream(retryStream);
      }
    }

    return response;
  }

  Future<http.BaseRequest> _cloneRequestWithNewToken(
    http.BaseRequest oldRequest,
  ) async {
    final token = await UserPreferences().getAccessToken();
    final headers = Map<String, String>.from(oldRequest.headers);

    headers['Authorization'] = 'Bearer $token';

    if (oldRequest is http.MultipartRequest) {
      final req = http.MultipartRequest(oldRequest.method, oldRequest.url)
        ..headers.addAll(headers);

      req.fields.addAll(oldRequest.fields);
      req.files.addAll(oldRequest.files);
      return req;
    }

    final req = http.Request(oldRequest.method, oldRequest.url)
      ..headers.addAll(headers);

    if (oldRequest is http.Request) {
      req.bodyBytes = oldRequest.bodyBytes;
    }
    return req;
  }

  Future<bool> _refreshToken() async {
    try {
      final refreshToken = await UserPreferences().getRefreshToken();
      if (refreshToken == null) return false;
      final Map<String, String> data = {ApiParams.key.token: refreshToken};

      final response = await AuthRepository().refreshToken(data);

      if (response.status == true && response.token != null) {
        await UserPreferences().saveTokens(response.token!);
        return true;
      }
    } catch (_) {}
    return false;
  }

  // =====================================================
  // API RESPONSE HANDLER
  // =====================================================
  MapSD handleApiResponse(
    http.Response response, {
    bool showToastOnError = true,
  }) {
    if (response.statusCode >= 500) {
      throw InternalSeverException("Server Error");
    }

    final body = response.body.trim();
    if (body.startsWith("<")) {
      throw FetchDataException("Invalid Server Response");
    }

    final MapSD json = jsonDecode(body);

    if (!json.containsKey('status') || !json.containsKey('message')) {
      throw FetchDataException("Malformed Response");
    }

    return json;
  }
}


