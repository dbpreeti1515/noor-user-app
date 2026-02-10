import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/models/get_product_list_model.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/repositories/market_place_dashboard_repo.dart';

class SubcategoryController extends GetxController {
  final MarketPlaceDashboardRepo _repo = MarketPlaceDashboardRepo();

  final RxList<GetProductListModel> productList = <GetProductListModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isMoreLoading = false.obs;

  final ScrollController scrollController = ScrollController();

  int _page = 1;
  final int _limit = 10;
  bool _hasMore = true;
  String? categoryId;
  String? categoryName;

  void setCategory(String? id, String? name) {
    if (categoryId != id) {
      categoryId = id;
      categoryName = name;
      _page = 1;
      _hasMore = true;
      productList.clear();
      getProducts(isInitial: true);
    }
  }

  Future<void> getProducts({bool isInitial = false}) async {
    if (isLoading.value || isMoreLoading.value) return;
    if (!isInitial && !_hasMore) return;

    try {
      if (isInitial) {
        isLoading.value = true;
      } else {
        isMoreLoading.value = true;
      }

      final GetProductList response = await _repo.getProductList(
        page: _page,
        limit: _limit,
        categoryId: categoryId,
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
      );
    } catch (e) {
      log("Error fetching subcategory products: $e");
    } finally {
      isLoading.value = false;
      isMoreLoading.value = false;
    }
  }

  void _setupPagination() {
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
              scrollController.position.maxScrollExtent - 200 &&
          !isLoading.value &&
          !isMoreLoading.value &&
          _hasMore) {
        getProducts();
      }
    });
  }

  @override
  void onInit() {
    super.onInit();
    _setupPagination();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}
