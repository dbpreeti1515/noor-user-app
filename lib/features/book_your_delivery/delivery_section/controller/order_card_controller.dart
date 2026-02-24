import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class OrderCardController extends GetxController {
  RxInt status = 0.obs;

  OrderCardController({required int statusValue}) {
    status.value = statusValue;
  }

  Color getStatusColor() {
    switch (status.value) {
      case 0:
        return AppColor.greenText.withAlpha((0.1 * 255).round());
      case 1:
        return AppColor.texthighlight.withAlpha((0.1 * 255).round());
      case 2:
        return AppColor.greenText.withAlpha((0.1 * 255).round());
      case 3:
        return AppColor.redIcon.withAlpha((0.1 * 255).round());
      case 4:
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
        return AppColor.texthighlight;
      case 2:
        return AppColor.greenText;
      case 3:
        return AppColor.redIcon;
      case 4:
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
        return "Pending";
      case 2:
        return "Delivered";
      case 3:
        return "Cancelled";
      case 4:
        return "Expired";
      default:
        return "In Delivery";
    }
  }
}
