import 'dart:developer';

import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/common/common_models/user_model.dart';
import 'package:seer_app/features/profile/repository/profile_repo.dart';
import 'package:seer_app/utils/routes/app_routes.dart';

class CurrentUserController extends GetxController {
  // ************************ Repositories ************************
  final ProfileRepo repo = ProfileRepo();

  // ************************ Variables ************************
  var userModel = Rxn<CurrentUserModel>();

  Future<void> getCurrentUser() async {
    try {
      ApiResponseHandler.handleResponse(
        response: await repo.getCurrentUser(),
        context: AppRouter.navigatorKey.currentContext!,
        onSuccess: (message, response) {
          log(response.data.toString());
          userModel.value = CurrentUserModel.fromJson(response.data);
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
