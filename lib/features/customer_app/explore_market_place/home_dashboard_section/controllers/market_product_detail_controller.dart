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

  // **************************** Api Methods *********************************
  Future<void> getProductDetail(BuildContext context, String id) async {
    try {
      if (context.mounted) {
        context.pushNamed(RouteConstants.marketproductDetail);
      }
      isLoading.value = true;
      final response = await repo.getProductDetail(id: id);
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: response,
        onSuccess: (message, response) {
          log("----------------- Product Detail ---- ${response.data}");
          productDetail.value = ProductDetailModel.fromJson(response.data);
        },
      );
    } catch (e) {
      log("----------------- Product Detail ---- ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> buyProduct(BuildContext context) async {
    try {
      FullScreenLoader.show();
      final body = {
        ApiParams.key.userId: productDetail.value.sellerId?.sId,
        ApiParams.key.productId: productDetail.value.sId,
        ApiParams.key.text: L10n.tr.heyCanYouGiveMeMoreInformation,
      };
      final response = await repo.buyProduct(body);
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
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
