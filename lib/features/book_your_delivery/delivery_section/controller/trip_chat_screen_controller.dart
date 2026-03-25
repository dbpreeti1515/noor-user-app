import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/models/trip_chat_model.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/repositories/delivery_repo.dart';

class TripChatScreenController extends GetxController {
  // ***************************** TextEditing Controller ************************************
  final messagesController = TextEditingController();

  // ***************************** RxBool ************************************
  final isLoading = false.obs;

  // ***************************** RxList ************************************
  final messages = <TripChatModel>[].obs;
  RxString currentUserId = ''.obs;

  // ***************************** Repositories ************************************
  final DeliveryRepo _repo = DeliveryRepo();
  @override
  void onInit() {
    super.onInit();
    _fetchCurrentUserId();
  }

  Future<void> _fetchCurrentUserId() async {
    final id = await UserPreferences().getUserId();
    currentUserId.value = id ?? '';
  }

  // ***************************** Api Calls ************************************
  Future<void> getTripChat({required String tripId}) async {
    try {
      isLoading.value = true;
      final response = await _repo.getTripChat(tripId: tripId);
      ApiResponseHandler.handleResponse(
        response: response,
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        onSuccess: (message, response) {
          final List<dynamic> data = response.data;
          final list = data.map((e) => TripChatModel.fromJson(e)).toList();
          messages.assignAll(list);
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendTripChat({required String tripId}) async {
    try {
      isLoading.value = true;
      final body = {"message": messagesController.text, "type": "text"};
      final response = await _repo.sendTripChat(tripId: tripId, body: body);
      ApiResponseHandler.handleResponse(
        response: response,
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        onSuccess: (message, response) {
          final dynamic data = response.data;
          if (data is List) {
            final list = data.map((e) => TripChatModel.fromJson(e)).toList();
            messages.addAll(list);
          } else if (data is Map<String, dynamic>) {
            messages.add(TripChatModel.fromJson(data));
          }
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
