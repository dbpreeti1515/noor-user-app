import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/data/services/chat_service.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/repositories/delivery_repo.dart';
import 'package:seer_app/features/common/common_models/common_chat_model.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';

// Controller managing real-time chat for a specific delivery trip
class TripChatScreenController extends GetxController {
  //------------------------------------------properties----------------------------------
  final DeliveryRepo _repo = DeliveryRepo();
  final ChatService _socketService = ChatService();
  final ScrollController scrollController = ScrollController();
  final TextEditingController messagesController = TextEditingController();

  //------------------------------------------variables & observables---------------------
  final RxBool isLoading = false.obs;
  final RxBool hasFetchedOnce = false.obs;
  final RxList<CommonChatModel> messages = <CommonChatModel>[].obs;
  final RxString currentUserId = ''.obs;

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onInit() {
    super.onInit();
    _fetchCurrentUserId();
  }

  @override
  void onClose() {
    messagesController.dispose();
    scrollController.dispose();
    super.onClose();
  }

  //------------------------------------------ui related methods--------------------------
  void initSocketAndJoin(String tripId) {
    _socketService.initSocket().then((_) async {
      if (currentUserId.value.isEmpty) await _fetchCurrentUserId();
      Future.delayed(const Duration(seconds: 1), () {
        if (_socketService.isConnected) _socketService.joinChatRoom(tripId);
      });
      _socketService.onChatMessageReceived = (message) {
        final isAlreadyPresent = messages.any((m) => m.sId == message.sId);
        final isMsgByMe = message.sender?.sId == currentUserId.value;
        if (!isAlreadyPresent && !isMsgByMe) messages.insert(0, message);
      };
    });
  }

  void closeSocket() {
    _socketService.onChatMessageReceived = null;
    _socketService.disconnect();
  }

  //------------------------------------------business logic functions--------------------
  Future<void> _fetchCurrentUserId() async {
    final id = await UserPreferences().getUserId();
    currentUserId.value = id ?? '';
  }

  //------------------------------------------api call functions--------------------------
  Future<void> getTripChat({required String tripId}) async {
    try {
      if (!hasFetchedOnce.value) isLoading.value = true;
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
      debugPrint("API Error: getTripChat | $e");
    } finally {
      isLoading.value = false;
      hasFetchedOnce.value = true;
    }
  }

  Future<void> sendTripChat({required String tripId}) async {
    final messageText = messagesController.text.trim();
    if (messageText.isEmpty) return;

    final tempMessage = CommonChatModel(
      sId: "temp_${DateTime.now().millisecondsSinceEpoch}",
      message: messageText,
      type: "text",
      createdAt: DateTime.now().toIso8601String(),
      sender: Sender(
        sId: currentUserId.value,
        name: await UserPreferences().getUserName(),
      ),
    );

    messages.insert(0, tempMessage);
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
          debugPrint("Trip Chat Sent | Response Data: ${response.data}");
        },
      );
    } catch (e) {
      debugPrint("API Error: sendTripChat | $e");
      messages.remove(tempMessage);
      messagesController.text = messageText;
    } finally {
      isLoading.value = false;
    }
  }
}









