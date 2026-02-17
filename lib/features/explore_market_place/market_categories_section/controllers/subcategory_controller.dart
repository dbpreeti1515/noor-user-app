import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/models/get_product_list_model.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/repositories/market_place_dashboard_repo.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/models/market_subcategory_model.dart';

class SubcategoryController extends GetxController {
  final MarketPlaceDashboardRepo _repo = MarketPlaceDashboardRepo();

  final RxList<GetProductListModel> productList = <GetProductListModel>[].obs;
  final RxList<SubCategoryData> subCategoryList = <SubCategoryData>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isSubCategoryLoading = false.obs;
  final RxBool isMoreLoading = false.obs;

  final ScrollController scrollController = ScrollController();

  int _page = 1;
  final int _limit = 20;
  bool _hasMore = true;
  String? categoryId;
  String? categoryName;
  String? subCategoryId;
  bool isProductMode = false;

  /// Initializes the category and subcategory context for product fetching.
  /// Used when navigating to the product list screen directly or from subcategories.
  void setCategory(String? categoryId, String? subCategoryId, String? name) {
    this.categoryId = categoryId;
    this.subCategoryId = subCategoryId;
    this.categoryName = name;
    isProductMode = true;
    _page = 1;
    _hasMore = true;
    productList.clear();
    update();
  }

  /// Fetches subcategories for a given parent category ID with pagination support.
  /// [parentId] is the ID of the top-level category.
  /// [isInitial] determines if we are loading the first page or appending more data.
  Future<void> getSubCategories(
    String parentId, {
    bool isInitial = true,
  }) async {
    isProductMode = false;
    if (isSubCategoryLoading.value || isMoreLoading.value) return;
    if (!isInitial && !_hasMore) return;

    this.categoryId = parentId;

    if (isInitial) {
      isSubCategoryLoading.value = true;
      _page = 1;
      _hasMore = true;
      subCategoryList.clear();
    } else {
      isMoreLoading.value = true;
    }
    update();

    try {
      final response = await _repo.getSubCategories(
        id: parentId,
        page: _page,
        limit: _limit,
      );
      ApiResponseHandler.handleResponse(
        response: response,
        shouldShowSnackbar: false,
        onSuccess: (message, data) {
          final subCatModel = MarketSubCategoryModel.fromJson(
            response.toJson(),
          );
          final newSubCategories = subCatModel.data ?? [];

          if (isInitial) {
            subCategoryList.assignAll(newSubCategories);
          } else {
            subCategoryList.addAll(newSubCategories);
          }

          if (subCatModel.pagination != null) {
            final currentPage = subCatModel.pagination?.currentPage ?? _page;
            final totalPages = subCatModel.pagination?.totalPages ?? 1;
            _hasMore = currentPage < totalPages;
            if (_hasMore) {
              _page = currentPage + 1;
            }
          } else {
            if (newSubCategories.length < _limit) {
              _hasMore = false;
            } else {
              _page++;
            }
          }
        },
      );
    } catch (e) {
      debugPrint("Error fetching sub categories: $e");
    } finally {
      isSubCategoryLoading.value = false;
      isMoreLoading.value = false;
      update();
    }
  }

  /// Fetches products based on current category and subcategory filters.
  /// Supports pagination: appends data if [isInitial] is false.
  Future<void> getProductList({bool isInitial = true}) async {
    if (isLoading.value || isMoreLoading.value) return;
    if (!isInitial && !_hasMore) return;

    if (isInitial) {
      isLoading.value = true;
      _page = 1;
      _hasMore = true;
      productList.clear();
    } else {
      isMoreLoading.value = true;
    }
    update();

    try {
      final response = await _repo.getProductList(
        page: _page,
        limit: _limit,
        categoryId: categoryId,
        subCategoryId: subCategoryId,
      );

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
    } catch (e) {
      debugPrint("Error fetching subcategory products: $e");
    } finally {
      isLoading.value = false;
      isMoreLoading.value = false;
      update();
    }
  }

  /// Sets up the scroll listener for lazy loading (pagination).
  /// Determines whether to fetch more subcategories or products based on [isProductMode].
  void _setupPagination() {
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
              scrollController.position.maxScrollExtent - 200 &&
          !isSubCategoryLoading.value &&
          !isLoading.value &&
          !isMoreLoading.value &&
          _hasMore) {
        if (isProductMode) {
          getProductList(isInitial: false);
        } else if (categoryId != null) {
          getSubCategories(categoryId!, isInitial: false);
        }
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
