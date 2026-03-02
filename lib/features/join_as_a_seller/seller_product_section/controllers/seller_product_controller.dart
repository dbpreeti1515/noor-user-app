import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/models/seller_product_model.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/repository/product_repo.dart';

class SellerProductController extends GetxController {
  final productList = <SellerProductModel>[].obs;
  final isLoading = false.obs;
  final isMoreLoading = false.obs;
  final RefreshController refreshController = RefreshController(
    initialRefresh: false,
  );

  int _page = 1;
  final int _limit = 10;
  bool _hasMore = true;

  @override
  void onInit() {
    super.onInit();
    getProducts();
  }

  Future<void> onRefresh() async {
    try {
      await getProducts(isInitial: true);
      refreshController.refreshCompleted();
    } catch (e) {
      refreshController.refreshFailed();
    }
  }

  // NOTE: These methods might need adjustment if used with AddProductModel
  // For now, I'll keep them but they might be deprecated for the list view
  void removeProduct(SellerProductModel product) {
    productList.remove(product);
  }

  // ************************ Repo ************************
  final ProductRepo _repo = ProductRepo();

  // ************************ Api Call ************************
  Future<void> getProducts({bool isInitial = true}) async {
    if (isInitial) {
      isLoading.value = true;
      _page = 1;
      _hasMore = true;
      productList.clear();
    } else {
      if (!_hasMore || isMoreLoading.value) return;
      isMoreLoading.value = true;
    }
    update();

    try {
      final response = await _repo.getProducts(_page, _limit);
      ApiResponseHandler.handleResponse(
        response: response,
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        onSuccess: (message, data) {
          final productData = SellerProductResponse.fromJson(response.toJson());
          debugPrint("productData: ${productData.toJson()}");
          final List<SellerProductModel> newProducts = productData.data ?? [];

          if (isInitial) {
            productList.assignAll(newProducts);
          } else {
            productList.addAll(newProducts);
          }

          if (productData.pagination != null) {
            final currentPage = productData.pagination?.currentPage ?? _page;
            final totalPages = productData.pagination?.totalPages ?? 1;
            _hasMore = currentPage < totalPages;
            if (_hasMore) {
              _page = currentPage + 1;
            }
          } else {
            if (newProducts.length < _limit) {
              _hasMore = false;
            } else {
              _page++;
            }
          }
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
      isMoreLoading.value = false;
      update();
    }
  }
}
