import 'package:flutter/material.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/routes/app_routes.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class FullScreenLoader {
  static bool _isOpen = false;

  /// Open a full-screen loading dialog
  static void show() {
    if (_isOpen) return;


    final context = L10n.navigatorKey.currentContext;
    if (context == null) return;

    _isOpen = true;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (context) => const PopScope(
            canPop: false,
            child: Center(
              child: CircularProgressIndicator(color: AppColor.primaryColor2),
            ),
          ),
    ).then((_) => _isOpen = false);
  }

  /// Close the loading dialog
  static void stopLoading() {
    if (_isOpen) {
      final context = L10n.navigatorKey.currentContext;
      if (context != null) {
        Navigator.of(context, rootNavigator: true).pop();
        _isOpen = false;
      }
    }
  }
}
