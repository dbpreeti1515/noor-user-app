import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/data/services/chat_service.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/repositories/delivery_repo.dart';
import 'package:seer_app/features/common/common_models/common_chat_model.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';

class TripChatScreenController extends GetxController {
  // ***************************** TextEditing Controller ************************************
  final messagesController = TextEditingController();

  // ***************************** RxBool ************************************
  final isLoading = false.obs;
  final hasFetchedOnce = false.obs;

  // ***************************** RxList ************************************
  final messages = <CommonChatModel>[].obs;
  RxString currentUserId = ''.obs;

  // ***************************** Repositories ************************************
  final DeliveryRepo _repo = DeliveryRepo();
  final ChatService _socketService = ChatService();
  final ScrollController scrollController = ScrollController();
  @override
  void onInit() {
    super.onInit();
    _fetchCurrentUserId();
  }

  void initSocketAndJoin(String tripId) {
    _socketService.initSocket().then((_) async {
      // Ensure userId is fetched before setting up listeners if not already
      if (currentUserId.value.isEmpty) {
        await _fetchCurrentUserId();
      }

      Future.delayed(const Duration(seconds: 1), () {
        if (_socketService.isConnected) {
          _socketService.joinChatRoom(tripId);
        }
      });
      _socketService.onChatMessageReceived = (message) {
        // Avoid adding duplicate messages if the message already exists in the list
        // or if it was sent by the current user (optimistically added)
        final isAlreadyPresent = messages.any((m) => m.sId == message.sId);
        final isMsgByMe = message.sender?.sId == currentUserId.value;

        if (!isAlreadyPresent && !isMsgByMe) {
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
    final id = await UserPreferences().getUserId();
    currentUserId.value = id ?? '';
  }

  // ***************************** Api Calls ************************************
  Future<void> getTripChat({required String tripId}) async {
    try {
      if (!hasFetchedOnce.value) {
        isLoading.value = true;
      }
      final response = await _repo.getTripChat(tripId: tripId);
      ApiResponseHandler.handleResponse(
        response: response,
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        onSuccess: (message, response) {
          final List<dynamic> data = response.data;
          final list = data.map((e) => CommonChatModel.fromJson(e)).toList();
          messages.assignAll(list.reversed.toList());
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
      hasFetchedOnce.value = true;
    }
  }

  Future<void> sendTripChat({required String tripId}) async {
    final messageText = messagesController.text.trim();
    if (messageText.isEmpty) return;

    // Optimistically add message to the list
    final tempMessage = CommonChatModel(
      sId: "temp_${DateTime.now().millisecondsSinceEpoch}",
      message: messageText,
      type: "text",
      createdAt: DateTime.now().toIso8601String(),
      sender: Sender(
        sId: currentUserId.value,
        name: await UserPreferences().getUserName(), // Get cached name
      ),
    );

    messages.insert(0, tempMessage);

    // // Jump/Animate to the bottom (index 0) when sending
    Future.delayed(const Duration(microseconds: 100), () {
      if (scrollController.hasClients) {
        scrollController.jumpTo(0);
        scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });

    try {
      isLoading.value = true;
      // final body = {"message": messagesController.text, "type": "text"};
      final body = {
        ApiParams.key.message: messageText,
        ApiParams.key.type: "text",
      };
      final response = await _repo.sendTripChat(tripId: tripId, body: body);
      messagesController.clear();
      ApiResponseHandler.handleResponse(
        response: response,
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        onSuccess: (message, response) {
          print("response.data: 💥💥${response.data}");
          // final dynamic data = response.data;
          // if (data is List) {
          //   final list = data.map((e) => TripChatModel.fromJson(e)).toList();
          //   messages.addAll(list);
          // } else if (data is Map<String, dynamic>) {
          //   messages.add(TripChatModel.fromJson(data));
          // }
        },
      );
    } catch (e) {
      log(e.toString());
      messages.remove(tempMessage);
      messagesController.text = messageText;
    } finally {
      isLoading.value = false;
    }
  }
}
