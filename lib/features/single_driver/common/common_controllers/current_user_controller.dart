import 'dart:developer';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/single_driver/common/common_models/current_user_model.dart';
import 'package:seer_app/features/single_driver/profile/repository/profile_repo.dart';

class CurrentUserController extends GetxController {
  // ************************ Repositories ************************
  final ProfileRepo repo = ProfileRepo();
  final RxBool isLoading = false.obs;

  final RxInt totalTrips = 0.obs;
  final RxInt totalBids = 0.obs;

  // ************************ Variables ************************
  var userModel = Rxn<CurrentUserModel>();

  Future<void> getCurrentUser() async {
    try {
      isLoading.value = true;
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: await repo.getCurrentUser(),
        onSuccess: (message, response) {
          final model = CurrentUserModel.fromJson(response.data);
          userModel.value = model;
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getDashboard() async {
    try {
      isLoading.value = true;
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: await repo.getDashboard(),
        onSuccess: (message, response) {
          totalTrips.value = response.data['totalTrips'];
          totalBids.value = response.data['totalBids'];
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ************************ LifeCycle ************************
  @override
  void onInit() {
    super.onInit();
    getCurrentUser();
    getDashboard();
  }
}










