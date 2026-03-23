import 'dart:developer';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/common/banner_section/repositories/banner_repo.dart';

class BannerController extends GetxController {
  final BannerRepo _repo = BannerRepo();

  final RxList<String> banners = <String>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
  }

  Future<void> getBanners() async {
    if (isLoading.value) return;

    // Delay execution to avoid "setState() or markNeedsBuild() called during build" error
    await Future.delayed(Duration.zero);

    try {
      isLoading.value = true;

      final response = await _repo.getBanners();

      ApiResponseHandler.handleResponse(
        response: response,
        shouldShowSnackbar: false,
        onSuccess: (message, res) {
          log("Banner Raw Data: ${res.data}");

          dynamic bannerData = res.data;

          if (bannerData is Map && bannerData['banners'] is List) {
            bannerData = bannerData['banners'];
          }

          if (bannerData is List) {
            banners.assignAll(bannerData.map((e) => e.toString()).toList());
            log("Banners Loaded: ${banners.length}");
          } else {
            log("Invalid banner format");
          }
        },
      );
    } catch (e) {
      log("Error fetching banners: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
