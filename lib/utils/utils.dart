import 'package:flutter/material.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class Utils {
  static int getStatusValue(String? status) {
    switch (status?.toLowerCase()) {
      case 'active':
        return 0;
      case 'pending':
        return 1;
      case 'completed':
        return 2;
      case 'cancelled':
        return 3;
      case 'expired':
        return 4;
      default:
        return 0;
    }
  }

  static Color getStatusColor(int status) {
    switch (status) {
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

  static Color getStatusTextColor(int status) {
    switch (status) {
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

  static String getStatusText(int status) {
    switch (status) {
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
