import 'dart:developer';

import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/common/common_models/user_model.dart';
import 'package:seer_app/features/profile/repository/profile_repo.dart';

class CurrentUserController extends GetxController {
  // ************************ Repositories ************************
  final ProfileRepo repo = ProfileRepo();

  // ************************ Variables ************************
  var userModel = Rxn<CurrentUserData>();

  Future<void> getCurrentUser() async {
    try {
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
      log(e.toString());
    }
  }

  // ************************ LifeCycle ************************
  @override
  void onInit() {
    super.onInit();
    getCurrentUser();
  }
}
