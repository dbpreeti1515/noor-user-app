import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:seer_app/utils/validators/validators.dart';

class ForgetOtpController extends GetxController {
  var canResendCode = false.obs;
  var hasError = false.obs;
  TextEditingController otpController = TextEditingController();

  Timer? _timer;
  final RxInt countdown = 30.obs;
  static const int _initialCountdown = 30;

  // Getter to check if timer is active
  bool get isTimerActive => countdown.value > 0;

  // Call this method before submitting
  bool validateOtpInput() {
    final result = Validator.validateOtp(otpController.text);
    hasError.value = result != null;
    return result == null;
  }

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  @override
  void onClose() {
    _timer?.cancel();
    otpController.dispose();
    super.onClose();
  }

  // Start the countdown timer
  void startTimer() {
    countdown.value = _initialCountdown;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown.value > 0) {
        countdown.value--;
      } else {
        timer.cancel();
      }
    });
  }

  // Stop the timer
  void stopTimer() {
    _timer?.cancel();
  }
}
