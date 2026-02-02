import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';

import '../../../utils/constants/enum.dart';
import '../../snackbar/app_snackbar.dart';

class ApiResponseHandler {
  static bool handleResponse({
    required ApiResponse response,
    required BuildContext context,
    bool successSnackbarHide = false,
    Function(String message, ApiResponse response)? onSuccess,
    Function(String message, ApiResponse response)? onError,
    bool shouldShowSnackbar =
        true, // Add the condition to control snackbar visibility
  }) {
    Status status = response.status;
    String message = response.message;

    log("API Status: $status");
    log("******");

    if (status == Status.success) {
      if (shouldShowSnackbar && context.mounted) {
        if (!successSnackbarHide) {
          AppSnackBar.showSnackbar(
            type: SnackbarType.success,
            title: message,
            context: context,
          );
        }
      }
      onSuccess?.call(message, response);
      return true;
    } else {
      log("Error status: $status, message: $message");
      if (shouldShowSnackbar && context.mounted) {
        AppSnackBar.showSnackbar(
          type:
              status == Status.error
                  ? SnackbarType.error
                  : SnackbarType.warning,
          title: status == Status.error ? "Server Error" : "Attention!",
          context: context,
          message: message,
        );
      }
      onError?.call(message, response);
      return false;
    }
  }
}
