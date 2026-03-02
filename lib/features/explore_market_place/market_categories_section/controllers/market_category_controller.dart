import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/repositories/market_place_dashboard_repo.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/models/market_category_group_model.dart';

class MarketCategoryController extends GetxController {
  final MarketPlaceDashboardRepo repo = MarketPlaceDashboardRepo();
  var isLoading = false.obs;
  List<MarketCategoryGroupModel> categoryGroups = [];
  Set<String> expandedCategories = {};
  final ScrollController scrollController = ScrollController();
  final RefreshController refreshController = RefreshController();

  void toggleCategoryExpansion(String categoryName) {
    if (expandedCategories.contains(categoryName)) {
      expandedCategories.remove(categoryName);
    } else {
      expandedCategories.add(categoryName);
    }
    update();
  }

  @override
  void onInit() {
    super.onInit();
    getCategoryGroups();
  }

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
      debugPrint("categoryGroups: ${response.data} +++++++++++++++++++++++");
    } catch (e) {
      debugPrint("Error fetching category groups: $e");
    } finally {
      isLoading.value = false;
      update();
    }
  }
}
