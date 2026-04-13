import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/features/common/authentication/models/sign_up_model.dart';
import 'package:seer_app/features/common/authentication/repositories/auth_repository.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';

// Controller managing the user registration and account creation process
class CommonSignupController extends GetxController {
  //------------------------------------------properties----------------------------------
  final AuthRepository _authRepository = AuthRepository();
  final UserPreferences _userPreferences = UserPreferences();

  //------------------------------------------variables & observables---------------------
  final RxBool isChecked = false.obs;
  final RxBool isObscure = true.obs;
  final RxBool isConfirmObscure = true.obs;
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final PhoneController phoneController = PhoneController(
    initialValue: const PhoneNumber(isoCode: IsoCode.IN, nsn: ''),
  );
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  //------------------------------------------ui related methods--------------------------
  void toggleCheckbox() => isChecked.value = !isChecked.value;
  void togglePasswordVisibility() => isObscure.value = !isObscure.value;
  void toggleConfirmPasswordVisibility() =>
      isConfirmObscure.value = !isConfirmObscure.value;

  //------------------------------------------api call for signup--------------------------
  Future<bool> signup(BuildContext context, String role) async {
    FullScreenLoader.show();
    final String? token = await FirebaseMessaging.instance.getToken();

    try {
      final Map<String, dynamic> data = {
        ApiParams.key.fullName: fullNameController.text.trim().capitalizeFirst,
        ApiParams.key.email: emailController.text.trim(),
        ApiParams.key.phoneNumber: phoneController.value.international.trim(),
        ApiParams.key.password: passwordController.text.trim(),
        ApiParams.key.role: role,
        ApiParams.key.termsAndConditions: isChecked.value,
        ApiParams.key.deviceToken: token ?? '',
      };

      debugPrint("API Request: Signup | Data: $data");

      bool signupSuccess = false;
      final response = await _authRepository.register(data);

      if (!context.mounted) return false;

      signupSuccess = ApiResponseHandler.handleResponse(
        response: response,
        context: context,
        onSuccess: (message, response) async {
          if (response.data != null) {
            final SignUpModel user = SignUpModel.fromJson(response.data);
            _userPreferences.setUserId(user.sId ?? '');
            _userPreferences.setUserName(user.fullName ?? '');
            _userPreferences.saveRole(user.role ?? role);
            if (response.token != null) {
              _userPreferences.saveTokens(response.token!);
            }
          }
        },
      );

      return signupSuccess;
    } catch (e) {
      debugPrint("API Error: Signup | Exception: $e");
      return false;
    } finally {
      FullScreenLoader.stopLoading();
    }
  }

  //------------------------------------------clear / reset functions---------------------
  void clearControllers() {
    fullNameController.clear();
    emailController.clear();
    passwordController.clear();
    phoneController.value = const PhoneNumber(isoCode: IsoCode.IN, nsn: '');
    confirmPasswordController.clear();
  }
}
