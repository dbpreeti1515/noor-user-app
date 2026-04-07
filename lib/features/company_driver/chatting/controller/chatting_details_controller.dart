import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/company_driver/chatting/repository/chat_repo.dart';

import 'package:seer_app/data/services/socket/socket_service.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import '../model/chat_detail_model.dart';

class ChattingDetailController extends GetxController {
  // ***************************** TextEditing Controller ************************************
  final messagesController = TextEditingController();

  // ***************************** RxBool ************************************
  final isLoading = false.obs;

  // ***************************** RxList ************************************
  final messages = <ChatDetailModel>[].obs;
  RxString currentUserId = ''.obs;

  // ***************************** Repositories ************************************
  final ChatRepo _repo = ChatRepo();
  final SocketService _socketService = SocketService();
  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    _fetchCurrentUserId();
  }

  void initSocketAndJoin(String tripId) {
    _socketService.initSocket().then((_) {
      Future.delayed(const Duration(seconds: 1), () {
        if (_socketService.isConnected) {
          _socketService.joinChatRoom(tripId);
        }
      });
      _socketService.onChatMessageReceived = (message) {
        // Avoid adding duplicate messages if the sender is the current user
        // (since they are already added via HTTP response)
        if (message.sender?.sId != currentUserId.value) {
          messages.insert(0, message);
        }
      };
    });
  }

  void closeSocket() {
    _socketService.onChatMessageReceived = null;
    _socketService.disconnect();
  }

  Future<void> _fetchCurrentUserId() async {
    final id = await UserPreferences().getDriverId();
    currentUserId.value = id ?? '';
  }

  // ***************************** Api Calls ************************************
  Future<void> getTripChat({required String tripId}) async {
    try {
      isLoading.value = true;
      final response = await _repo.getAllmessages(tripId: tripId);
      ApiResponseHandler.handleResponse(
        response: response,
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        onSuccess: (message, response) {
          final List<dynamic> data = response.data;
          final list = data.map((e) => ChatDetailModel.fromJson(e)).toList();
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

  Future<void> sendTripChat({required String tripId}) async {
    final messageText = messagesController.text.trim();
    if (messageText.isEmpty) return;

    // Optimistically add message to the list
    final tempMessage = ChatDetailModel(
      sId: "temp_${DateTime.now().millisecondsSinceEpoch}",
      message: messageText,
      type: "text",
      createdAt: DateTime.now().toIso8601String(),
      sender: Sender(
        sId: currentUserId.value,
        name: await UserPreferences().getDriverName(), // Get cached name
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
      final body = {
        ApiParams.key.message: messageText,
        ApiParams.key.type: "text",
      };
      final response = await _repo.sendTripChat(tripId: tripId, body: body);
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















