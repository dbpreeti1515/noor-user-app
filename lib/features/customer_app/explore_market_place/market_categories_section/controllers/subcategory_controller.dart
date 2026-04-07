import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/common/common_models/get_product_list_model.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/repositories/market_place_dashboard_repo.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_categories_section/models/market_subcategory_model.dart';

// Controller managing subcategories and their associated products with pagination
class SubcategoryController extends GetxController {
  //------------------------------------------properties----------------------------------
  final MarketPlaceDashboardRepo _repo = MarketPlaceDashboardRepo();
  final ScrollController scrollController = ScrollController();
  final int _limit = 20;

  //------------------------------------------variables & observables---------------------
  final RxList<GetProductListModel> productList = <GetProductListModel>[].obs;
  final RxList<SubCategoryData> subCategoryList = <SubCategoryData>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isSubCategoryLoading = false.obs;
  final RxBool isMoreLoading = false.obs;

  int _page = 1;
  bool _hasMore = true;
  String? categoryId;
  String? categoryName;
  String? subCategoryId;
  bool isProductMode = false;

  //------------------------------------------lifecycle methods---------------------------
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

  //------------------------------------------ui related methods--------------------------
  void setCategory(String? categoryId, String? subCategoryId, String? name) {
    this.categoryId = categoryId;
    this.subCategoryId = subCategoryId;
    categoryName = name;
    isProductMode = true;
    _page = 1;
    _hasMore = true;
    productList.clear();
    update();
  }

  //------------------------------------------business logic functions--------------------
  void _setupPagination() {
    scrollController.addListener(() {
      final double threshold = scrollController.position.maxScrollExtent - 200;
      if (scrollController.position.pixels >= threshold &&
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

  //------------------------------------------api call functions--------------------------
  Future<void> getSubCategories(
    String parentId, {
    bool isInitial = true,
  }) async {
    isProductMode = false;
    if (isSubCategoryLoading.value || isMoreLoading.value) {
      return;
    }
    if (!isInitial && !_hasMore) {
      return;
    }

    categoryId = parentId;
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
      debugPrint("API Error: getSubCategories | $e");
    } finally {
      isSubCategoryLoading.value = false;
      isMoreLoading.value = false;
      update();
    }
  }

  Future<void> getProductList({bool isInitial = true}) async {
    if (isLoading.value || isMoreLoading.value) {
      return;
    }
    if (!isInitial && !_hasMore) {
      return;
    }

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
      debugPrint("API Error: getProductList | $e");
    } finally {
      isLoading.value = false;
      isMoreLoading.value = false;
      update();
    }
  }
}







