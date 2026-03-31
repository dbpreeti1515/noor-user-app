import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/data/services/chat_service.dart';
import 'package:seer_app/features/explore_market_place/market_chatting_section/models/get_all_messages.dart';
import 'package:seer_app/features/explore_market_place/market_chatting_section/repositories/chat_repo.dart';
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

  //socket methods
  // void connectToSocket(String conversationId) {
  //   _socketService.connect();
  //   _socketService.joinRoom("marketplace_chat_$conversationId");
  //   _socketService.on("message", (data) {
  //     messages.add(GetAllMessages.fromJson(data));
  //   });
  // }

  // void disconnectFromSocket(String conversationId) {
  //   _socketService.leaveRoom("marketplace_chat_$conversationId");
  //   _socketService.disconnect();
  // }
  void initSocketAndJoinForMarketChat(String conversationId) {
    _socketService.initSocket().then((_) async {
      // Ensure userId is fetched before setting up listeners if not already
      if (currentUserId.value.isEmpty) {
        await _fetchCurrentUserId();
      }

      if (_socketService.isConnected) {
        _socketService.joinMarketplaceChat(conversationId);
      } else {
        // If not connected yet, the listener in ChatService will handle it or we can retry
        Future.delayed(const Duration(seconds: 1), () {
          if (_socketService.isConnected) {
            _socketService.joinMarketplaceChat(conversationId);
          }
        });
      }

      _socketService.onMarketplaceMessageReceived = (message) {
        // Avoid adding duplicate messages if the message already exists in the list
        final isAlreadyPresent = messages.any((m) => m.sId == message.sId);

        if (!isAlreadyPresent) {
          messages.add(message);
        }
      };
    });
  }

  void closeSocket(String conversationId) {
    _socketService.leaveMarketplaceChat(conversationId);
    _socketService.onMarketplaceMessageReceived = null;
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
          messages.assignAll(list);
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
    try {
      isLoading.value = true;
      final response = await _chatRepo.sendMessage(
        id: conversationId,
        body: {ApiParams.key.text: message},
      );
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: response,
        onSuccess: (successMsg, response) {
          final dynamic data = response.data;
          if (data is List) {
            final list = data.map((e) => GetAllMessages.fromJson(e)).toList();
            for (var msg in list) {
              if (!messages.any((m) => m.sId == msg.sId)) {
                messages.add(msg);
              }
            }
          } else if (data is Map<String, dynamic>) {
            final msg = GetAllMessages.fromJson(data);
            if (!messages.any((m) => m.sId == msg.sId)) {
              messages.add(msg);
            }
          }
        },
      );
    } catch (e) {
      log("Error sending message: ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }
}
