import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/models/categories_model.dart';
import 'package:seer_app/features/common/common_models/get_product_list_model.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/repositories/market_place_dashboard_repo.dart';

class MarketDashboardController extends GetxController {
  // ***************************** Categories List *****************************
  final RxList<CategoriesModel> categories = <CategoriesModel>[].obs;
  final RxList<GetProductListModel> productList = <GetProductListModel>[].obs;
  final RxBool isLoading = false.obs;
  RxBool isProductListLoading = false.obs;
  RxBool isMoreProductListLoading = false.obs;
  RxBool isFirstLoad = true.obs;

  final ScrollController productListController = ScrollController();
  final RefreshController refreshController = RefreshController(
    initialRefresh: false,
  );
  int _page = 1;
  final int _limit = 10;
  bool _hasMore = true;

  //
  void _setupProductListPagination() {
    productListController.addListener(() {
      if (productListController.position.pixels >=
              productListController.position.maxScrollExtent - 200 &&
          !_isLoadingAny() &&
          _hasMore) {
        getProductList();
      }
    });
  }

  bool _isLoadingAny() =>
      isProductListLoading.value || isMoreProductListLoading.value;

  // ***************************** Repositories *****************************
  final MarketPlaceDashboardRepo repo = MarketPlaceDashboardRepo();

  Future<void> getCategories() async {
    try {
      isLoading.value = true;
      final ApiResponse response = await repo.getCategories();
      log(
        "categories data-------------------------- ${response.data.toString()}",
      );

      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: response,
        onSuccess: (message, response) {
          final data = response.data;
          if (data is List) {
            categories.assignAll(
              data.map((e) => CategoriesModel.fromJson(e)).toList(),
            );
          }
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  /// Fetches the product list with pagination.
  /// [isInitial] reset page count and clears existing products if true.
  Future<void> getProductList({bool isInitial = false}) async {
    if (_isLoadingAny()) return;

    try {
      if (isInitial) {
        _page = 1;
        _hasMore = true;
        productList.clear();
        isProductListLoading.value = true;
      } else {
        if (!_hasMore) return;
        isMoreProductListLoading.value = true;
      }
      update(); // Ensure UI updates for loading state

      final GetProductList response = await repo.getProductList(
        page: _page,
        limit: _limit,
      );

      final apiResponse = ApiResponse(
        status: Status.success,
        message: response.message ?? '',
        data: response.data,
      );

      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: apiResponse,
        onSuccess: (message, apiRes) {
          final newProducts = response.data ?? [];

          if (isInitial) {
            productList.assignAll(newProducts);
          } else {
            productList.addAll(newProducts);
          }

          if (response.pagination != null) {
            final currentPage = response.pagination?.currentPage ?? _page;
            final totalPages = response.pagination?.totalPages ?? 1;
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
        onError: (message, _) {
          log("Error: $message");
        },
      );
    } catch (e) {
      log("MarketDashboardController.getProductList error: ${e.toString()}");
    } finally {
      isProductListLoading.value = false;
      isMoreProductListLoading.value = false;
      update(); // Ensure UI updates after data fetch
    }
  }

  /// Refreshes the dashboard by reloading categories and products.
  Future<void> refreshDashboard() async {
    try {
      isFirstLoad.value = true;
      await Future.delayed(Duration(seconds: 2));
      isFirstLoad.value = false;
      getCategories();
      await getProductList(isInitial: true);
      refreshController.refreshCompleted();
    } catch (e) {
      refreshController.refreshFailed();
    }
  }

  // Future<void> onRefresh() async {
  //   try {
  //     await getProducts(isInitial: true);
  //     refreshController.refreshCompleted();
  //   } catch (e) {
  //     refreshController.refreshFailed();
  //   }
  // }

  @override
  void onInit() {
    super.onInit();
    isFirstLoad.value = true;
    Future.delayed(Duration(seconds: 2), () {
      isFirstLoad.value = false;
      getCategories();
      getProductList(isInitial: true);
    });

    _setupProductListPagination();
  }
}
