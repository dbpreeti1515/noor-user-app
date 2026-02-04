import 'dart:developer';

import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/models/categories_model.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/repositories/market_place_dashboard_repo.dart';

class CategoriesItemsController extends GetxController {
  // ***************************** Categories List *****************************
  final RxList<CategoriesModel> categories = <CategoriesModel>[].obs;
  final RxBool isLoading = false.obs;

  // ***************************** Repositories *****************************
  final MarketPlaceDashboardRepo repo = MarketPlaceDashboardRepo();

  Future<void> getCategories() async {
    try {
      isLoading.value = true;
      final ApiResponse response = await repo.getCategories();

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

  @override
  void onInit() {
    super.onInit();
    getCategories();
  }
}
