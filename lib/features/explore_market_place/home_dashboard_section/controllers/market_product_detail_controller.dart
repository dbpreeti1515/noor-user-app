import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/models/product_detail_model.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/repositories/market_place_dashboard_repo.dart';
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
}
