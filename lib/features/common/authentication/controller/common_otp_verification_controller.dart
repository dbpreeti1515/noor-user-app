import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/features/common/authentication/models/sign_up_model.dart';
import 'package:seer_app/features/common/authentication/repositories/auth_repository.dart';
import 'package:seer_app/features/common/profile_section/controller/common_language_controller.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';

// Controller managing OTP verification for the registration flow
class CommonOtpVerificationController extends GetxController {
  //------------------------------------------properties----------------------------------
  final AuthRepository _authRepository = AuthRepository();
  final UserPreferences _userPreferences = UserPreferences();
  static const int _initialCountdown = 30;
  Timer? _timer;

  //------------------------------------------variables & observables---------------------
  final RxBool canResendCode = false.obs;
  final RxBool hasError = false.obs;
  final RxInt countdown = _initialCountdown.obs;
  final TextEditingController otpController = TextEditingController();

  //------------------------------------------lifecycle methods---------------------------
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

  //------------------------------------------business logic functions--------------------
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

  void stopTimer() => _timer?.cancel();

  //------------------------------------------api call for resend otp---------------------
  Future<void> resendOtp(BuildContext context, String phoneNumber) async {
    FullScreenLoader.show();
    try {
      final Map<String, String> data = {ApiParams.key.phoneNumber: phoneNumber};

      debugPrint("API Request: Resend OTP | Data: $data");

      final response = await _authRepository.resendTOP(data);
      if (!context.mounted) return;

      ApiResponseHandler.handleResponse(
        response: response,
        context: context,
        onSuccess: (message, response) => startTimer(),
      );
    } catch (e) {
      debugPrint("API Error: Resend OTP | Exception: $e");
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

      debugPrint("API Request: Verify OTP | Data: $data");

      bool isSuccess = false;
      final response = await _authRepository.verifyOtp(data);

      if (!context.mounted) return false;

      isSuccess = ApiResponseHandler.handleResponse(
        response: response,
        context: context,
        onSuccess: (message, response) {
          if (response.data != null) {
            final SignUpModel user = SignUpModel.fromJson(response.data);
            _userPreferences.setUserId(user.sId ?? '');
            _userPreferences.setUserName(user.fullName ?? '');
            _userPreferences.saveRole(user.role ?? '');

            if (user.language != null && user.language!.isNotEmpty) {
              if (Get.isRegistered<CommonLanguageController>()) {
                Get.find<CommonLanguageController>().updateLanguageLocally(
                  user.language!,
                );
              } else {
                Get.put(
                  CommonLanguageController(),
                ).updateLanguageLocally(user.language!);
              }
            }
          }

          if (response.token != null) {
            _userPreferences.saveTokens(response.token!);
          }
        },
      );

      return isSuccess;
    } catch (e) {
      debugPrint("API Error: Verify OTP | Exception: $e");
      return false;
    } finally {
      FullScreenLoader.stopLoading();
    }
  }
}
