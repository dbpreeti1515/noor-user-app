import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/data/services/chat_service.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_chatting_section/models/get_all_messages.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_chat_section/repository/seller_chat_repo.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';

class SellerChatDetailController extends GetxController {
  // ***************************** TextEditing Controller ************************************
  final messagesController = TextEditingController();

  // ***************************** RxBool ************************************
  final isLoading = false.obs;

  // ***************************** RxList ************************************
  final messages = <GetAllMessages>[].obs;
  RxString currentUserId = ''.obs;

  // ***************************** Repositories ************************************
  final SellerChatRepo _repo = SellerChatRepo();
  final ChatService _socketService = ChatService();
  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    _fetchCurrentUserId();
  }

  void initSocketAndJoin(String conversationId) async {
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

  // ***************************** Api Calls ************************************
  Future<void> getSellerChat({required String conversationId}) async {
    try {
      isLoading.value = true;
      final response = await _repo.getAllMessages(conversationId);
      ApiResponseHandler.handleResponse(
        response: response,
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        onSuccess: (message, response) {
          final List<dynamic> data = response.data;
          final list = data.map((e) => GetAllMessages.fromJson(e)).toList();

          // Store messages newest-first for easier animation and reverse handling
          messages.assignAll(list.reversed.toList());
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendSellerMessage({required String conversationId}) async {
    final messageText = messagesController.text.trim();
    if (messageText.isEmpty) return;

    // Optimistically add message to the list
    final tempMessage = GetAllMessages(
      sId: "temp_${DateTime.now().millisecondsSinceEpoch}",
      content: messageText,
      type: "text",
      createdAt: DateTime.now().toIso8601String(),
      sender: Sender(
        sId: currentUserId.value,
        name: await UserPreferences().getUserName(),
      ),
    );

    messages.insert(0, tempMessage);

    // // Jump/Animate to the bottom (index 0) when sending
    if (scrollController.hasClients) {
      scrollController.jumpTo(100);
      scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }

    try {
      final body = {ApiParams.key.text: messageText};
      final response = await _repo.sendSellerMessages(
        conversationId: conversationId,
        body: body,
      );
      ApiResponseHandler.handleResponse(
        response: response,
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        onSuccess: (message, response) {
          // Find the temp message index and replace it
          // final index = messages.indexOf(tempMessage);

          // final dynamic data = response.data;
          // if (data is Map<String, dynamic>) {
          //   final realMessage = ChatDetailModel.fromJson(data);
          //   if (index != -1) {
          //     messages[index] = realMessage;
          //   } else {
          //     messages.insert(0, realMessage);
          //   }
          // }
        },
      );
    } catch (e) {
      log(e.toString());
      messages.remove(tempMessage);
      messagesController.text = messageText;
    }
  }
}









