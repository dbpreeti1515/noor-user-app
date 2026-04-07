import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/single_driver/profile/repository/profile_repo.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';
import 'package:seer_app/utils/components/snackbar/app_snackbar.dart';

class HelpSupportController extends GetxController {
  // ------------------- TextEditingController -------------------
  TextEditingController messageController = TextEditingController();

  // ------------------- Repo ------------------------
  final repo = ProfileRepo();

  // ------------------- Help Support ------------------------
  Future<void> submitHelpSupport(BuildContext context) async {
    try {
      FullScreenLoader.show();
      final data = {ApiParams.key.message: messageController.text};
      final response = await repo.helpSupport(data);
      if (context.mounted) {
        ApiResponseHandler.handleResponse(
          response: response,
          context: context,
          // onSuccess: (message, _) {
          //   context.pop();
          //   messageController.clear();
          // },
          onSuccess: (message, _) async {
            if (context.mounted) {
              context.pop();
              AppSnackBar.showSnackbar(context: context, title: message);
            }
            messageController.clear();
          },
        );
      }
    } catch (e, st) {
      log("*****************${e.toString()}");
      log("*****************${st.toString()}");
    } finally {
      FullScreenLoader.stopLoading();
    }
  }
}














