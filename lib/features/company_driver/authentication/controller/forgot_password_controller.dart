import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/company_driver/data/repositories/auth_repository.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';

class ForgotPasswordController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();

  PhoneController phoneNumberController = PhoneController(
    initialValue: PhoneNumber(isoCode: IsoCode.IN, nsn: ''),
  );
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<bool> sendOtp(BuildContext context) async {
    if (!(formKey.currentState?.validate() ?? false)) return false;

    FullScreenLoader.show();
    try {
      final Map<String, String> data = {
        ApiParams.key.phoneNumber:
            '+${phoneNumberController.value.countryCode}${phoneNumberController.value.nsn}',
      };

      bool forgetPasswordSuccess = false;
      forgetPasswordSuccess = ApiResponseHandler.handleResponse(
        response: await _authRepository.forgotPassword(data),
        context: context,
        onSuccess: (message, response) {
          return true;
        },
      );

      return forgetPasswordSuccess;
    } catch (e) {
      return false;
    } finally {
      FullScreenLoader.stopLoading();
    }
  }

  void clearController() {
    phoneNumberController.value = PhoneNumber(isoCode: IsoCode.IN, nsn: '');
  }

  @override
  void onClose() {
    phoneNumberController.dispose();
    super.onClose();
  }
}













