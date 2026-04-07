// ignore_for_file: use_build_context_synchronously

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/features/single_driver/authentication/repositories/auth_repository.dart';
import 'package:seer_app/features/single_driver/authentication/model/user_model.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';
import 'package:seer_app/utils/components/snackbar/app_snackbar.dart';
import 'package:seer_app/utils/constants/enum.dart';

class SignupController extends GetxController {
  //--------------------------------------repo--------------------------------------
  final AuthRepository _authRepository = AuthRepository();
  final UserPreferences _userPreferences = UserPreferences();

  //----------------variables/contr----------------
  final isChecked = false.obs;
  final isObscure = true.obs;
  final isConfirmObscure = true.obs;
  final emailController = TextEditingController();
  final fullNameController = TextEditingController();
  final phoneController = PhoneController(
    initialValue: PhoneNumber(isoCode: IsoCode.IN, nsn: ''),
  );
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  //--------------------helper function-------------
  toggleCheckbox() {
    isChecked.value = !isChecked.value;
  }

  togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }

  toggleConfirmPasswordVisibility() {
    isConfirmObscure.value = !isConfirmObscure.value;
  }

  //-------------------------------------------------api call for signup--------------------
  Future<bool> signup(BuildContext context) async {
    String? token = await FirebaseMessaging.instance.getToken();
    FullScreenLoader.show();
    try {
      final Map<String, dynamic> data = {
        ApiParams.key.fullName: fullNameController.text.trim(),
        ApiParams.key.email: emailController.text.trim(),
        ApiParams.key.phoneNumber: phoneController.value.international.trim(),
        ApiParams.key.password: passwordController.text.trim(),
        ApiParams.key.role: ApiParams.key.driver,
        ApiParams.key.termsAndConditions: isChecked.value,
        ApiParams.key.deviceToken: token,
      };
      debugPrint(
        "data is -----------------signuppppppppppppp----------------$data",
      );
      bool signupSuccess = false;
      signupSuccess = ApiResponseHandler.handleResponse(
        response: await _authRepository.register(data),
        context: context,
        onSuccess: (message, response) async {
          debugPrint(
            "data is -----------------signup----------------${response.data}",
          );
          if (response.data != null) {
            UserModel user = UserModel.fromJson(response.data);
            _userPreferences.setDriverId(user.sId ?? '');
            _userPreferences.setDriverName(user.fullName ?? '');
          }
        },
      );
      return signupSuccess;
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

  //------------------------------------dispose--------------------------------

  clearControllers() {
    emailController.clear();
    passwordController.clear();
    phoneController.value = const PhoneNumber(isoCode: IsoCode.IN, nsn: '');
    confirmPasswordController.clear();
  }

  //-----------------------dispose------------------
  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    fullNameController.dispose();
    phoneController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}















