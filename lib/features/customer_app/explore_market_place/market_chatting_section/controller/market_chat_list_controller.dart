import 'dart:developer';

import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_chatting_section/models/market_chat_model.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_chatting_section/repositories/chat_repo.dart';

class MarketChatListController extends GetxController {
  // ************************** Rx Variables *************************
  RxBool isLoading = false.obs;
  RxList<MarketChatListModel> chatList = <MarketChatListModel>[].obs;

  // ************************** Repostories *************************
  final ChatRepo _chatRepo = ChatRepo();

  // ************************** Methods *************************
  Future<void> getMarketPlaceChatList() async {
    try {
      isLoading.value = true;
      final response = await _chatRepo.getMarketPlaceChatList();
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: response,
        onSuccess: (message, response) {
          log(response.data.toString());
          final List<dynamic> data = response.data;
          final list =
              data.map((e) => MarketChatListModel.fromJson(e)).toList();
          chatList.assignAll(list);
        },
      );
    } catch (e) {
      log("Error fetching market chat list: ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    getMarketPlaceChatList();
  }
}







