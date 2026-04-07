import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/features/company_driver/data/repositories/auth_repository.dart';
import 'package:seer_app/utils/components/snackbar/app_snackbar.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';
import 'package:seer_app/utils/constants/enum.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';

class OtpVerificationController extends GetxController {
  //--------------------------------------repo--------------------------------------
  final AuthRepository _authRepository = AuthRepository();
  final UserPreferences _userPreferences = UserPreferences();

  //----------------------------------var /contr------------------------------------

  var canResendCode = false.obs;
  var hasError = false.obs;
  Timer? _timer;
  final RxInt countdown = 30.obs;
  static const int _initialCountdown = 30;
  TextEditingController otpController = TextEditingController();

  //----------------------------------helper function------------------------------------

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
      AppSnackBar.showSnackbar(
        context: context,
        title: L10n.tr.dr_error,
        message: L10n.tr.dr_somethingWentWrongTryAgain,
        type: SnackbarType.error,
      );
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
          debugPrint("OTP verified successfully");

          // Save user data after successful OTP verification
          // if (response.data != null) {
          //   UserModel user = UserModel.fromJson(response.data);
          //   _userPreferences.setDriverId(user.sId ?? '');
          //   _userPreferences.setDriverName(user.fullName ?? '');
          //   debugPrint("User data saved: ${user.fullName} (${user.sId})");
          // }

          // Save authentication token after OTP verification
          if (response.token != null) {
            _userPreferences.saveTokens(response.token!);
            debugPrint("Token saved successfully after OTP verification");
          } else {
            debugPrint(
              "Warning: No token received in OTP verification response",
            );
          }
        },
      );
      return isSuccess;
    } catch (e) {
      AppSnackBar.showSnackbar(
        context: context,
        title: L10n.tr.dr_error,
        message: L10n.tr.dr_somethingWentWrongTryAgain,
        type: SnackbarType.error,
      );
      return false;
    } finally {
      FullScreenLoader.stopLoading();
    }
  }
}
















