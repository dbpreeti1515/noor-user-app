import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/company_driver/data/repositories/auth_repository.dart';
import 'package:seer_app/utils/validators/validators.dart';

import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';

class ForgetOtpController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();

  var canResendCode = false.obs;
  var hasError = false.obs;
  late TextEditingController otpController;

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

  Future<bool> verifyOtp(BuildContext context, String phonenumber) async {
    if (!validateOtpInput()) return false;

    FullScreenLoader.show();
    try {
      final Map<String, String> data = {
        ApiParams.key.phoneNumber: phonenumber,
        ApiParams.key.otp: otpController.text.trim(),
      };
      bool verifyOtpSuccess = false;

      verifyOtpSuccess = ApiResponseHandler.handleResponse(
        response: await _authRepository.verifyOtp(data),
        context: context,
        successSnackbarHide: false,
        onSuccess: (message, response) {
          return true;
        },
      );
      return verifyOtpSuccess;
    } catch (e) {
      return false;
    } finally {
      FullScreenLoader.stopLoading();
    }
  }

  Future<bool> resendOTP(BuildContext context, String phonenumber) async {
    FullScreenLoader.show();
    try {
      final Map<String, String> data = {
        ApiParams.key.phoneNumber: phonenumber,
        ApiParams.key.otp: otpController.text.trim(),
      };
      bool verifyOtpSuccess = false;

      verifyOtpSuccess = ApiResponseHandler.handleResponse(
        response: await _authRepository.resendTOP(data),
        context: context,
        onSuccess: (message, response) {
          return true;
        },
      );
      return verifyOtpSuccess;
    } catch (e) {
      return false;
    } finally {
      FullScreenLoader.stopLoading();
    }
  }

  @override
  void onInit() {
    super.onInit();
    otpController = TextEditingController();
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














