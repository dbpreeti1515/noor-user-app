import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/common/common_models/user_model.dart';
import 'package:seer_app/features/common/profile_section/repository/profile_repo.dart';

// Controller managing the currently logged-in user's profile data
class CurrentUserController extends GetxController {
  //------------------------------------------properties----------------------------------
  final ProfileRepo repo = ProfileRepo();

  //------------------------------------------variables & observables---------------------
  final RxBool isLoading = false.obs;
  final Rxn<CurrentUserData> userModel = Rxn<CurrentUserData>();

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onInit() {
    super.onInit();
    getCurrentUser();
  }

  //------------------------------------------api call functions--------------------------
  Future<void> getCurrentUser() async {
    try {
      isLoading.value = true;
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: await repo.getCurrentUser(),
        onSuccess: (message, response) {
          final model = CurrentUserData.fromJson(response.data);
          userModel.value = model;
        },
      );
    } catch (e) {
      debugPrint("API Error: getCurrentUser | $e");
    } finally {
      isLoading.value = false;
    }
  }

  //------------------------------------------clear / reset functions---------------------
  void clearUserData() {
    userModel.value = null;
  }
}





