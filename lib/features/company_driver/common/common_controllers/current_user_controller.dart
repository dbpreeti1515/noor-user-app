import 'dart:developer';

import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/company_driver/common/common_models/current_user_model.dart';
import 'package:seer_app/features/company_driver/profile/repository/profile_repository.dart';

class CurrentUserController extends GetxController {
  // ************************ Repositories ************************
  final ProfileRepository repo = ProfileRepository();
  final RxBool isLoading = false.obs;

  // ************************ Variables ************************
  var userModel = Rxn<CurrentUserData>();
  Future<void> getCurrentUser() async {
    try {
      isLoading.value = true;
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: await repo.getProfile(),
        onSuccess: (message, response) {
          final model = CurrentUserData.fromJson(response.data);
          userModel.value = model;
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
  }
}











