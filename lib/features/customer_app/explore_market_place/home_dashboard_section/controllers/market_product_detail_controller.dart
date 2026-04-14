import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/models/product_detail_model.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/repositories/market_place_dashboard_repo.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_chatting_section/controller/market_chat_list_controller.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_chatting_section/models/get_all_messages.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/alert_dialog/custom_alert_dialog.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class MarketProductDetailController extends GetxController {
  //******************************* Page Controller ****************************
  final PageController pageController = PageController();

  //******************************* Rx Variables ****************************
  RxInt currentIndex = 0.obs;
  RxBool isLoading = false.obs;
  Rx<ProductDetailModel> productDetail = ProductDetailModel().obs;

  //******************************* Page Change Method ****************************
  void onPageChanged(int index) {
    currentIndex.value = index;
  }

  // **************************** Repositories *********************************
  final MarketPlaceDashboardRepo repo = MarketPlaceDashboardRepo();

  void resetProductDetail() {
    currentIndex.value = 0;
    productDetail.value = ProductDetailModel();
  }

  // **************************** Api Methods *********************************
  Future<void> getProductDetail(
    BuildContext context,
    String id, {
    String? origin,
  }) async {
    try {
      resetProductDetail();
      isLoading.value = true;

      if (context.mounted) {
        context.pushNamed(
          RouteConstants.marketproductDetail,
          extra: origin ?? '',
        );
      }

      final response = await repo.getProductDetail(id: id);

      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: response,
        onSuccess: (message, response) {
          productDetail.value = ProductDetailModel.fromJson(response.data);
        },
        onError: (message, response) {
          resetProductDetail();
        },
      );
    } catch (e) {
      resetProductDetail();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> buyProduct(BuildContext context) async {
    try {
      final chatController =
          Get.isRegistered<MarketChatListController>()
              ? Get.find<MarketChatListController>()
              : Get.put(MarketChatListController());

      await chatController.getMarketPlaceChatList();

      final productId = productDetail.value.sId;
      final hasExistingPurchase = chatController.chatList.any(
        (chat) => chat.productId == productId,
      );

      if (hasExistingPurchase) {
        if (context.mounted) {
          CustomAlertPopup.showCustomAlertPopup(
            context: context,
            icon: Icons.warning_amber_rounded,
            title: L10n.tr.alert,
            description: L10n.tr.alreadyPurchasedDescription,
            onTapText: L10n.tr.goToChat,
            onTap: () {
              context.pop();
              context.pushNamed(
                RouteConstants.marketChatDetail,
                extra: {
                  'id':
                      chatController.chatList
                          .firstWhere((chat) => chat.productId == productId)
                          .sId,
                  'name': productDetail.value.sellerId?.name,
                  'imageUrl': productDetail.value.sellerId?.sellerimage,
                },
              );
            },
            isSingle: false,
            cancelTap: () => context.pop(),
            cancelText: L10n.tr.ok,
          );
        }
        return;
      }

      FullScreenLoader.show();
      final body = {
        ApiParams.key.userId: productDetail.value.sellerId?.sId,
        ApiParams.key.productId: productDetail.value.sId,
        ApiParams.key.text: L10n.tr.heyCanYouGiveMeMoreInformation,
      };
      final response = await repo.buyProduct(body);
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: true,
        successSnackbarHide: true,
        response: response,
        onSuccess: (message, response) async {
          final controller = Get.put(MarketChatListController());
          final data = BuyProduct.fromJson(response.data);
          log("----------------- Buy Product ---- $data");
          if (context.mounted) {
            await context.pushNamed(
              RouteConstants.marketChatDetail,
              extra: {
                'id': data.messages?[0].conversationId,
                'name': productDetail.value.sellerId?.name,
                'imageUrl': productDetail.value.sellerId?.sellerimage,
              },
            );
            controller.getMarketPlaceChatList();
          }
        },
      );
    } catch (e) {
      log("----------------- Buy Product ---- ${e.toString()}");
    } finally {
      FullScreenLoader.stopLoading();
    }
  }
}
