import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_prefrence.dart';
import 'package:seer_app/features/explore_market_place/market_chatting_section/models/get_all_messages.dart';
import 'package:seer_app/features/explore_market_place/market_chatting_section/repositories/chat_repo.dart';

class ChattingDetailsController extends GetxController {
  // ********************* TextEditing Controllers ****************
  final messagesController = TextEditingController();

  // **************************** Rx Variables *************************
  RxBool isLoading = false.obs;
  RxList<GetAllMessages> messages = <GetAllMessages>[].obs;
  RxString currentUserId = ''.obs;

  // **************************** Repositories *************************
  final ChatRepo _chatRepo = ChatRepo();

  @override
  void onInit() {
    super.onInit();
    _fetchCurrentUserId();
  }

  Future<void> _fetchCurrentUserId() async {
    final id = await UserPreferences().getUserId();
    currentUserId.value = id ?? '';
  }

  // **************************** Methods *************************


  Future<void> getAllMessages(String conversationId) async {
    try {
      isLoading.value = true;
      final response = await _chatRepo.getAllMessages(conversationId);
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: response,
        onSuccess: (message, response) {
          final List<dynamic> data = response.data;
          final list = data.map((e) => GetAllMessages.fromJson(e)).toList();
          messages.assignAll(list);
        },
      );
    } catch (e) {
      log("Error fetching messages: ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }
}
