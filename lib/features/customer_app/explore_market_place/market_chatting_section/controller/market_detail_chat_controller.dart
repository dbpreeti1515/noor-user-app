import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/data/services/chat_service.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_chatting_section/models/get_all_messages.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_chatting_section/repositories/chat_repo.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';

class ChattingDetailsController extends GetxController {
  // ********************* TextEditing Controllers ****************
  final messagesController = TextEditingController();

  // **************************** Rx Variables *************************
  RxBool isLoading = false.obs;
  RxList<GetAllMessages> messages = <GetAllMessages>[].obs;
  RxString currentUserId = ''.obs;

  // **************************** Repositories *************************
  final ChatRepo _chatRepo = ChatRepo();
  final ChatService _socketService = ChatService();
  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    _fetchCurrentUserId();
  }

  void initSocketAndJoin(String conversationId) async {
    // Ensure we have the user ID for message filtering before the first socket message arrives
    if (currentUserId.value.isEmpty) {
      await _fetchCurrentUserId();
    }

    _socketService.initSocket().then((_) {
      _socketService.joinMarketplaceChat(conversationId);
    });

    _socketService.onMarketplaceMessageReceived = (message) {
      if (message.sender?.sId != currentUserId.value) {
        messages.insert(0, message);
      }
    };
  }

  void closeSocket() {
    _socketService.onMarketplaceMessageReceived = null;
    _socketService.disconnect();
  }

  Future<void> _fetchCurrentUserId() async {
    final id = await UserPreferences().getUserId();
    currentUserId.value = id ?? '';
  }

  // **************************** Methods *************************

  Future<void> getAllMessages(String conversationId) async {
    try {
      messages.clear();
      isLoading.value = true;
      final response = await _chatRepo.getAllMessages(conversationId);
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: response,
        onSuccess: (message, response) {
          log("----------------- All Messages ---- ${response.data}");
          final List<dynamic> data = response.data;
          final list = data.map((e) => GetAllMessages.fromJson(e)).toList();
          messages.assignAll(list.reversed.toList());
        },
      );
    } catch (e) {
      log("Error fetching messages: ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendMessage({
    required String conversationId,
    required String message,
  }) async {
    if (message.trim().isEmpty) return;

    // Optimistically add message to the list
    final tempMessage = GetAllMessages(
      sId: "temp_${DateTime.now().millisecondsSinceEpoch}",
      content: message,
      type: "text",
      createdAt: DateTime.now().toIso8601String(),
      sender: Sender(
        sId: currentUserId.value,
        name: await UserPreferences().getUserName(),
      ),
    );

    messages.insert(0, tempMessage);

    if (scrollController.hasClients) {
      scrollController.jumpTo(100);
      scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }

    try {
      final response = await _chatRepo.sendMessage(
        id: conversationId,
        body: {ApiParams.key.text: message},
      );
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: response,
        onSuccess: (successMsg, response) {
          // final dynamic data = response.data;
          // if (data is Map<String, dynamic>) {
          //   final realMessage = GetAllMessages.fromJson(data);
          //   final index = messages.indexOf(tempMessage);
          //   if (index != -1) {
          //     messages[index] = realMessage;
          //   }
          // }
        },
      );
    } catch (e) {
      log("Error sending message: ${e.toString()}");
      messages.remove(tempMessage);
    }
  }
}









