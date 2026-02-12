import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/models/get_product_list_model.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/repositories/market_place_dashboard_repo.dart';

class MarketSearchProductController extends GetxController {
  final MarketPlaceDashboardRepo _repo = MarketPlaceDashboardRepo();
  final TextEditingController searchController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  final RxList<GetProductListModel> productList = <GetProductListModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isMoreLoading = false.obs;

  Timer? _debounce;
  int _page = 1;
  final int _limit = 10;
  bool _hasMore = true;

  @override
  void onInit() {
    super.onInit();
    searchController.addListener(_onSearchChanged);
    scrollController.addListener(_onScroll);
  }

  @override
  void onClose() {
    searchController.removeListener(_onSearchChanged);
    scrollController.removeListener(_onScroll);
    searchController.dispose();
    scrollController.dispose();
    _debounce?.cancel();
    super.onClose();
  }

  void _onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (searchController.text.trim().isNotEmpty) {
        _fetchProducts(isInitial: true);
      } else {
        productList.clear();
      }
    });
  }

  void _onScroll() {
    if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent - 200 &&
        !isLoading.value &&
        !isMoreLoading.value &&
        _hasMore) {
      _fetchProducts(isInitial: false);
    }
  }

  Future<void> _fetchProducts({bool isInitial = false}) async {
    if (searchController.text.trim().isEmpty) return;

    if (isInitial) {
      isLoading.value = true;
      _page = 1;
      _hasMore = true;
      productList.clear();
    } else {
      isMoreLoading.value = true;
    }

    try {
      final GetProductList response = await _repo.getProductList(
        page: _page,
        limit: _limit,
        search: searchController.text.trim(),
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
      // Handle error quietly or show simple snackbar if needed
    } finally {
      isLoading.value = false;
      isMoreLoading.value = false;
    }
  }

  //-------clear
  void clearSearch() {
    searchController.clear();
    productList.clear();
    isLoading.value = false;
    isMoreLoading.value = false;
    _page = 1;
    _hasMore = true;
  }
}
