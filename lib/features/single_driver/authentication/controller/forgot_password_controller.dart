// ignore_for_file: use_build_context_synchronously

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/single_driver/authentication/repositories/auth_repository.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';
import 'package:seer_app/utils/components/snackbar/app_snackbar.dart';
import 'package:seer_app/utils/constants/enum.dart';

class ForgotPasswordController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();
  final phoneController = PhoneController(
    initialValue: PhoneNumber(isoCode: IsoCode.IN, nsn: ''),
  );

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<bool> sendOtp(BuildContext context) async {
    if (!(formKey.currentState?.validate() ?? false)) return false;

    FullScreenLoader.show();
    try {
      final Map<String, String> data = {
        ApiParams.key.phoneNumber: phoneController.value.international.trim(),
      };

      bool forgetPasswordSuccess = false;
      forgetPasswordSuccess = ApiResponseHandler.handleResponse(
        response: await _authRepository.forgotPassword(data),
        context: context,
        onSuccess: (message, response) {
          // Success handling
        },
      );

      return forgetPasswordSuccess;
    } catch (e) {
      AppSnackBar.showSnackbar(
        context: context,
        title: 'Error',
        message: 'Something went wrong. Please try again.',
        type: SnackbarType.error,
      );
      return false;
    } finally {
      FullScreenLoader.stopLoading();
    }
  }

  void clearController() {
    phoneController.value = PhoneNumber(isoCode: IsoCode.IN, nsn: '');
  }
}














