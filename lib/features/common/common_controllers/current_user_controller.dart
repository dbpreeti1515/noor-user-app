import 'dart:developer';

import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/common/common_models/user_model.dart';
import 'package:seer_app/features/profile/repository/profile_repo.dart';

class CurrentUserController extends GetxController {
  // ************************ Repositories ************************
  final ProfileRepo repo = ProfileRepo();

  // ************************ Variables ************************
  var userModel = Rxn<CurrentUserModel>();

  Future<void> getCurrentUser() async {
    try {
      ApiResponseHandler.handleResponse(
        response: await repo.getCurrentUser(),
        context: L10n.navigatorKey.currentContext!,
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
