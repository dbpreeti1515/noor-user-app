import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_product_section/models/seller_product_model.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_product_section/repository/product_repo.dart';

// Controller managing the seller's product list with pagination and refresh capabilities
class SellerProductController extends GetxController {
  //------------------------------------------properties----------------------------------
  final ProductRepo _repo = ProductRepo();
  final int _limit = 15;

  //------------------------------------------variables & observables---------------------
  final RxList<SellerProductModel> productList = <SellerProductModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isMoreLoading = false.obs;

  int _page = 1;
  bool _hasMore = true;

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onInit() {
    super.onInit();
    getProducts();
  }

  //------------------------------------------ui related methods--------------------------
  Future<bool> onRefresh() async {
    try {
      await getProducts(isInitial: true);
      return true;
    } catch (e) {
      return false;
    }
  }

  void removeProduct(SellerProductModel product) {
    productList.remove(product);
  }

  //------------------------------------------api call functions--------------------------
  Future<void> getProducts({bool isInitial = true}) async {
    if (isInitial) {
      isLoading.value = true;
      _page = 1;
      _hasMore = true;
      productList.clear();
    } else {
      if (!_hasMore || isMoreLoading.value) {
        return;
      }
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
          log("Product Data: ${productData.toJson()}");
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
      debugPrint("API Error: getProducts | $e");
    } finally {
      isLoading.value = false;
      isMoreLoading.value = false;
      update();
    }
  }
}
