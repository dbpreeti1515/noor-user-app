import 'dart:developer';
import 'dart:io';
import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/features/common_driver_sections/common_driver_models/booking_trips_model.dart';
import 'package:seer_app/utils/api_constants/api_constants.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/constants/enum.dart';

class BookingsRepo {
  final NetworkApiServices _apiService = NetworkApiServices();

  ///--------------------3 in in--------------------
  Future<ApiResponse<List<BookingDetailData>>> getBookings({
    required BookingTripsStatus status,
    required int page,
    required int limit,
  }) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getDriverBookings,
      method: HttpMethod.get,
      includeHeaders: true,
      queryParams: {
        ApiParams.key.status: status.name,
        ApiParams.key.page: page,
        ApiParams.key.limit: limit,
      },
    );
    log(response.toString());
    return ApiResponse.fromJson(
      response,
      (d) =>
          (d as List)
              .map((x) => BookingDetailData.fromJson(x as Map<String, dynamic>))
              .toList(),
    );
  }

  ///--------------------3 in in--------------------
  Future<ApiResponse> getBookingDetail(String id) async {
    final response = await _apiService.sendHttpRequest(
      endpoints:
          "${ApiConstants.endPoints.getDriverBookingDetail}/$id/trip-details",
      method: HttpMethod.get,
      includeHeaders: true,
    );
    log(response.toString());
    return ApiResponse.fromJson(response, (d) => d);
  }

  ///--------------------Arrive at Pickup--------------------
  Future<ApiResponse> arriveAtPickup(String tripId) async {
    final endpoint = ApiConstants.endPoints.arriveAtPickup.replaceAll(
      'tripId',
      tripId,
    );
    final response = await _apiService.sendHttpRequest(
      endpoints: endpoint,
      method: HttpMethod.post,
      includeHeaders: true,
    );
    log("Arrive Pickup Response: $response");
    return ApiResponse.fromJson(response, (d) => d);
  }

  ///--------------------Upload Proof--------------------
  Future<ApiResponse> uploadProof({
    required String tripId,
    required String stage,
    required List<File> documents,
    int? deliveryIndex,
  }) async {
    final endpoint = ApiConstants.endPoints.uploadProof.replaceAll(
      'tripId',
      tripId,
    );

    final Map<String, dynamic> body = {ApiParams.key.stage: stage};
    if (deliveryIndex != null) {
      body[ApiParams.key.deliveryIndex] = deliveryIndex;
    }

    final response = await _apiService.sendHttpRequest(
      endpoints: endpoint,
      method: HttpMethod.post,
      includeHeaders: true,
      body: body,
      files: {"documents": documents},
    );
    log("Upload Proof Response: $response");
    return ApiResponse.fromJson(response, (d) => d);
  }

  ///--------------------Verify Pickup OTP--------------------
  Future<ApiResponse> verifyPickupOtp({
    required String tripId,
    required MapSD body,
  }) async {
    final endpoint = ApiConstants.endPoints.verifyPickupOtp.replaceAll(
      'tripId',
      tripId,
    );

    final response = await _apiService.sendHttpRequest(
      endpoints: endpoint,
      method: HttpMethod.post,
      includeHeaders: true,
      body: body,
    );
    log("Verify Pickup OTP Response: $response");
    return ApiResponse.fromJson(response, (d) => d);
  }

  ///--------------------Arrive at Delivery--------------------
  Future<ApiResponse> arriveAtDelivery({
    required String tripId,
    required int deliveryIndex,
  }) async {
    final endpoint = ApiConstants.endPoints.arrivedDelivery.replaceAll(
      'tripId',
      tripId,
    );

    final response = await _apiService.sendHttpRequest(
      endpoints: endpoint,
      method: HttpMethod.post,
      includeHeaders: true,
      body: {ApiParams.key.deliveryIndex: deliveryIndex},
    );
    log("Arrive Delivery Response: $response");
    return ApiResponse.fromJson(response, (d) => d);
  }

  ///--------------------Verify Delivery OTP--------------------
  Future<ApiResponse> verifyDeliveryOtp({
    required String tripId,
    required MapSD body,
  }) async {
    final endpoint = ApiConstants.endPoints.verifyDeliveryOtp.replaceAll(
      'tripId',
      tripId,
    );

    final response = await _apiService.sendHttpRequest(
      endpoints: endpoint,
      method: HttpMethod.post,
      includeHeaders: true,
      body: body,
    );
    log("Verify Delivery OTP Response: $response");
    return ApiResponse.fromJson(response, (d) => d);
  }

  ///--------------------Resend Trip OTP--------------------
  Future<ApiResponse> resendTripOtp({
    required String tripId,
    required MapSD body,
  }) async {
    final endpoint = ApiConstants.endPoints.resendTripOtp.replaceAll(
      'tripId',
      tripId,
    );

    final response = await _apiService.sendHttpRequest(
      endpoints: endpoint,
      method: HttpMethod.post,
      includeHeaders: true,
      body: body,
    );
    log("Resend OTP Response: $response");
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> getAllmessages({required String tripId}) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: "${ApiConstants.endPoints.getAllmessages}/$tripId",
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> sendTripChat({
    required String tripId,
    required MapSD body,
  }) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: "${ApiConstants.endPoints.sendMessage}/$tripId",
      method: HttpMethod.post,
      includeHeaders: true,
      body: body,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> startTrip({required String tripId}) async {
    final endpoint = ApiConstants.endPoints.startTrip.replaceAll(
      'tripId',
      tripId,
    );
    final response = await _apiService.sendHttpRequest(
      endpoints: endpoint,
      method: HttpMethod.post,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> cancelTrip({
    required String id,
    required MapSD body,
  }) async {
    final endpoint = ApiConstants.endPoints.cencelTrip.replaceAll('tripId', id);
    final response = await _apiService.sendHttpRequest(
      endpoints: endpoint,
      method: HttpMethod.patch,
      includeHeaders: true,
      body: body,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }
}
