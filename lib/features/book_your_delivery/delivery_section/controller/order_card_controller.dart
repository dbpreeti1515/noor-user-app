import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class ReviewBookingScreenController extends GetxController {
  RxInt status = 0.obs;

  ReviewBookingScreenController({required int statusValue}) {
    status.value = statusValue;
  }

  Color getStatusColor() {
    switch (status.value) {
      case 0:
        return AppColor.greenText.withAlpha((0.1 * 255).round());
      case 1:
        return AppColor.redIcon.withAlpha((0.1 * 255).round());
      default:
        return AppColor.greenText.withAlpha((0.1 * 255).round());
    }
  }

  Color getStatusTextColor() {
    switch (status.value) {
      case 0:
        return AppColor.greenText;
      case 1:
        return AppColor.redIcon;
      default:
        return AppColor.greenText;
    }
  }

  String getStatusText() {
    switch (status.value) {
      case 0:
        return "In Delivery";
      case 1:
        return "Canceled";
      default:
        return "In Delivery";
    }
  }
}
