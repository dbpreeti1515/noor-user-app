import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class OtpVerificationController extends GetxController {
  var canResendCode = false.obs;
  var hasError = false.obs;
  TextEditingController otpController = TextEditingController();
}
