import 'dart:developer';

import 'package:get/get.dart';
import 'package:seer_app/features/common/common_models/user_model.dart';
import 'package:seer_app/features/profile/repository/profile_repo.dart';

class CurrentUserController extends GetxController {
  // ************************ Repositories ************************
  final ProfileRepo repo = ProfileRepo();

  // ************************ Variables ************************
  var userModel = Rxn<CurrentUserData>();

  Future<void> getCurrentUser() async {
    try {
      final response = await repo.getCurrentUser();
      final user = CurrentUserModel.fromJson(response);
      if (user.status == 'success' && user.data != null) {
        userModel.value = user.data;
        log("........... Current user: ${userModel.value?.toJson()}");
        log("........... Current user's id: ${userModel.value?.sId}");
      }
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
