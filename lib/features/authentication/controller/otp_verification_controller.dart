import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:seer_app/utils/validators/validators.dart';

class OtpVerificationController extends GetxController {
  var canResendCode = false.obs;
  var hasError = false.obs;
  TextEditingController otpController = TextEditingController();
  bool validateOtpInput() {
    final result = Validator.validateOtp(otpController.text);
    hasError.value = result != null;
    return result == null;
  }
}
