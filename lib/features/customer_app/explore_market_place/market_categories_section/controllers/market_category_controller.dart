import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/repositories/market_place_dashboard_repo.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_categories_section/models/market_category_group_model.dart';

// Controller managing marketplace categories, their grouping, and expansion/collapse logic
class MarketCategoryController extends GetxController {
  //------------------------------------------properties----------------------------------
  final MarketPlaceDashboardRepo repo = MarketPlaceDashboardRepo();
  final ScrollController scrollController = ScrollController();

  //------------------------------------------variables & observables---------------------
  final RxBool isLoading = false.obs;
  List<MarketCategoryGroupModel> categoryGroups = [];
  Set<String> expandedCategories = {};

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onInit() {
    super.onInit();
    getCategoryGroups();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  //------------------------------------------ui related methods--------------------------
  void toggleCategoryExpansion(String categoryName) {
    if (expandedCategories.contains(categoryName)) {
      expandedCategories.remove(categoryName);
    } else {
      expandedCategories.add(categoryName);
    }
    update();
  }

  //------------------------------------------api call functions--------------------------
  Future<void> getCategoryGroups() async {
    isLoading.value = true;
    update();
    try {
      final response = await repo.getCategoryGroups();
      ApiResponseHandler.handleResponse(
        response: response,
        shouldShowSnackbar: false,
        onSuccess: (message, data) {
          if (data.data != null) {
            categoryGroups =
                (data.data as List)
                    .map((e) => MarketCategoryGroupModel.fromJson(e))
                    .toList();
          }
        },
      );
      debugPrint("Category Groups Loaded: ${response.data}");
    } catch (e) {
      debugPrint("API Error: getCategoryGroups | $e");
    } finally {
      isLoading.value = false;
      update();
    }
  }
}







