import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class ProductViewListtileController extends GetxController {
  RxInt status = 0.obs;
  ProductViewListtileController({required int statusValue}) {
    status.value = statusValue;
  }

  Color getStatusTextColor() {
    switch (status.value) {
      case 0:
        return AppColor.greenText;
      case 1:
        return AppColor.texthighlight;
      default:
        return AppColor.greenText;
    }
  }

  String getStatusText() {
    switch (status.value) {
      case 0:
        return L10n.tr.inStock;
      case 1:
        return L10n.tr.outOfStock;
      default:
        return "In Delivery";
    }
  }

  Color getStatusColor() {
    switch (status.value) {
      case 0:
        return AppColor.greenText.withAlpha((0.1 * 255).round());
      case 1:
        return AppColor.texthighlight.withAlpha((0.1 * 255).round());
      default:
        return AppColor.greenText.withAlpha((0.1 * 255).round());
    }
  }
}
