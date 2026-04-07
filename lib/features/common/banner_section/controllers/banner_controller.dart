import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/common/banner_section/repositories/banner_repo.dart';

// Controller managing promo banners fetched from the API
class BannerController extends GetxController {
  //------------------------------------------properties----------------------------------
  final BannerRepo _repo = BannerRepo();

  //------------------------------------------variables & observables---------------------
  final RxList<String> banners = <String>[].obs;
  final RxBool isLoading = false.obs;

  //------------------------------------------api call functions--------------------------
  Future<void> getBanners() async {
    if (isLoading.value) {
      return;
    }

    // Delay execution to avoid "setState() or markNeedsBuild() called during build" error
    await Future.delayed(Duration.zero);

    try {
      isLoading.value = true;
      final response = await _repo.getBanners();

      ApiResponseHandler.handleResponse(
        response: response,
        shouldShowSnackbar: false,
        onSuccess: (message, res) {
          debugPrint("Banner Raw Data: ${res.data}");
          dynamic bannerData = res.data;

          if (bannerData is Map && bannerData['banners'] is List) {
            bannerData = bannerData['banners'];
          }

          if (bannerData is List) {
            banners.assignAll(bannerData.map((e) => e.toString()).toList());
            debugPrint("Banners Loaded: ${banners.length}");
          } else {
            debugPrint("Invalid banner format");
          }
        },
      );
    } catch (e) {
      debugPrint("Error fetching banners: $e");
    } finally {
      isLoading.value = false;
    }
  }
}





