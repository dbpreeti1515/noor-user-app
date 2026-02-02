import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/authentication/repositories/auth_repository.dart';
import 'package:seer_app/utils/Api%20Constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';

class ForgetOtpController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();

  var canResendCode = false.obs;
  var hasError = false.obs;
  TextEditingController otpController = TextEditingController();

  Timer? _timer;
  final RxInt countdown = 50.obs;
  static const int _initialCountdown = 50;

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

  void startTimer() {
    countdown.value = _initialCountdown;
    canResendCode.value = false;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown.value > 0) {
        countdown.value--;
      } else {
        canResendCode.value = true;
        timer.cancel();
      }
    });
  }

  void stopTimer() {
    _timer?.cancel();
  }

  //------------------------------------------api call for resend otp---------------------
  Future<void> resendOtp(BuildContext context, String phoneNumber) async {
    FullScreenLoader.show();
    try {
      final Map<String, String> data = {ApiParams.key.phoneNumber: phoneNumber};
      debugPrint("data is -----------------resend otp----------------$data");
      ApiResponseHandler.handleResponse(
        response: await _authRepository.resendTOP(data),
        context: context,
        onSuccess: (message, response) {
          startTimer();
        },
      );
    } catch (e) {
      debugPrint("error is -----------------resend otp----------------$e");
    } finally {
      FullScreenLoader.stopLoading();
    }
  }

  //------------------------------------------api call for verify otp---------------------
  Future<bool> verifyOtp(BuildContext context, String phoneNumber) async {
    FullScreenLoader.show();
    try {
      final Map<String, String> data = {
        ApiParams.key.phoneNumber: phoneNumber,
        ApiParams.key.otp: otpController.text.trim(),
      };
      debugPrint("data is -----------------otp----------------$data");
      bool isSuccess = false;
      isSuccess = ApiResponseHandler.handleResponse(
        response: await _authRepository.verifyOtp(data),
        context: context,
        onSuccess: (message, response) {
          clearText();
        },
      );
      return isSuccess;
    } catch (e) {
      return false;
    } finally {
      FullScreenLoader.stopLoading();
    }
  }

  //------clear text fields------------------
  void clearText() {
    otpController.clear();
  }
}
