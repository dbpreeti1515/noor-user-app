import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BidTimerController extends GetxController {
  final int initialMinutes;
  final int initialSeconds;
  final DateTime? closedAt;

  RxInt minutes = 0.obs;
  RxInt seconds = 0.obs;

  RxString placedBidAmount = ''.obs;
  RxBool isTimerEnded = false.obs;
  RxBool isButtonEnabled = false.obs;
  RxBool isBidButtonEnabled = true.obs;
  RxBool isLoading = false.obs;

  final TextEditingController bidAmountController = TextEditingController();

  Timer? _timer;

  BidTimerController({
    required this.initialMinutes,
    required this.initialSeconds,
    this.closedAt,
  });

  @override
  void onInit() {
    super.onInit();
    if (closedAt != null) {
      final remaining = closedAt!.difference(DateTime.now());
      if (remaining.isNegative) {
        minutes.value = 0;
        seconds.value = 0;
        isTimerEnded.value = true;
      } else {
        minutes.value = remaining.inMinutes;
        seconds.value = remaining.inSeconds % 60;
      }
    } else {
      minutes.value = initialMinutes;
      seconds.value = initialSeconds;
    }
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (minutes.value == 0 && seconds.value == 0) {
        isTimerEnded.value = true;
        _timer?.cancel();
      } else {
        if (seconds.value == 0) {
          minutes.value--;
          seconds.value = 59;
        } else {
          seconds.value--;
        }
      }
    });
  }

  void toggleButton() {
    isButtonEnabled.value = !isButtonEnabled.value;
  }

  void toggleBidButton() {
    isBidButtonEnabled.value = !isBidButtonEnabled.value;
  }

  @override
  void onClose() {
    _timer?.cancel();
    bidAmountController.dispose();
    super.onClose();
  }
}









