import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class ReviewBookingScreenController extends GetxController {
  RxInt pickUpStatus = 0.obs;
  RxInt dropOffStatus = 0.obs;

  ReviewBookingScreenController({
    required int pickupValue,
    required int dropOffValue,
  }) {
    pickUpStatus.value = pickupValue;
    dropOffStatus.value = dropOffValue;
  }

  Color getStatusColor(int value) {
    return value == 1
        ? AppColor.greenText.withAlpha((0.1 * 255).round())
        : AppColor.texthighlight.withAlpha((0.1 * 255).round());
  }

  Color getStatusTextColor(int value) {
    return value == 1 ? AppColor.greenText : AppColor.texthighlight;
  }

  String getPickUpStatusText() {
    return pickUpStatus.value == 1 ? "Pick-Up" : "Loading";
  }

  String getDropOffStatusText() {
    return dropOffStatus.value == 1 ? "Deliver" : "Pending";
  }

  bool shouldShowFeedbackButton() {
    return pickUpStatus.value == 1 && dropOffStatus.value == 1;
  }
}
