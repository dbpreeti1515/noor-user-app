import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/features/common/authentication/models/login_model.dart';
import 'package:seer_app/features/common/authentication/repositories/auth_repository.dart';
import 'package:seer_app/features/common/profile_section/controller/common_language_controller.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';
import 'package:seer_app/utils/components/snackbar/app_snackbar.dart';
import 'package:seer_app/utils/constants/enum.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

// Controller managing the user login process and session persistence
class CommonLoginController extends GetxController {
  //------------------------------------------properties----------------------------------
  final AuthRepository _authRepository = AuthRepository();
  final UserPreferences _userPreferences = UserPreferences();

  //------------------------------------------variables & observables---------------------
  final RxBool isObscure = true.obs;
  final RxBool isChecked = false.obs;
  final PhoneController phoneController = PhoneController(
    initialValue: const PhoneNumber(isoCode: IsoCode.SA, nsn: ''),
  );
  final TextEditingController passwordController = TextEditingController();

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onClose() {
    phoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  //------------------------------------------ui related methods--------------------------
  void togglePasswordVisibility() => isObscure.value = !isObscure.value;
  void toggleCheckbox() => isChecked.value = !isChecked.value;

  //------------------------------------------api call for login--------------------------
  Future<void> login(BuildContext context, String role) async {
    FullScreenLoader.show();
    final String? token = await FirebaseMessaging.instance.getToken();

    try {
      final Map<String, String> data = {
        ApiParams.key.phoneNumber: phoneController.value.international,
        ApiParams.key.password: passwordController.text.trim(),
        ApiParams.key.role:
            (role == UserType.driver.name ||
                    role == UserType.company_driver.name)
                ? UserType.driver.name
                : role,
        ApiParams.key.deviceToken: token ?? '',
      };

      log("API Request: Login | Data: $data");

      final response = await _authRepository.login(data);

      ApiResponseHandler.handleResponse(
        response: response,
        context: context,
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        onSuccess: (message, response) async {
          final LoginDataModel authModel = LoginDataModel.fromJson(
            response.data,
          );

          _userPreferences.setUserId(authModel.sId ?? '');
          _userPreferences.setUserName(authModel.fullName ?? '');
          _userPreferences.saveRole(authModel.role ?? role);

          if (authModel.language != null && authModel.language!.isNotEmpty) {
            if (Get.isRegistered<CommonLanguageController>()) {
              Get.find<CommonLanguageController>().updateLanguageLocally(
                authModel.language!,
              );
            } else {
              Get.put(
                CommonLanguageController(),
              ).updateLanguageLocally(authModel.language!);
            }
          }

          if (response.token != null) {
            _userPreferences.saveTokens(response.token!);
          }

          if (role == UserType.driver.name &&
              authModel.role == 'company_driver') {
            AppSnackBar.showSnackbar(
              context: context,
              title: L10n.tr.attention,
              message: L10n.tr.errUserNotFound,
              type: SnackbarType.error,
            );
          } else {
            AppSnackBar.showSnackbar(
              context: context,
              title: message,
              type: SnackbarType.success,
            );
            if (authModel.isVerified == true) {
              clearControllers();
              context.pushReplacementNamed(
                role == UserType.company_driver.name
                    ? RouteConstants.enableLocation
                    : RouteConstants.accountVerification,
              );
            } else {
              context.pushNamed(
                RouteConstants.otpVerification,
                extra: {'number': phoneController.value.international},
              );
            }
          }
        },
        onError: (message, response) {
          AppSnackBar.showSnackbar(
            context: context,
            title: L10n.tr.error,
            message: message,
            type: SnackbarType.error,
          );
        },
      );
    } catch (e) {
      debugPrint("API Error: Login | Exception: $e");
    } finally {
      FullScreenLoader.stopLoading();
    }
  }

  //------------------------------------------clear / reset functions---------------------
  void clearControllers() {
    phoneController.value = const PhoneNumber(isoCode: IsoCode.SA, nsn: '');
    passwordController.clear();
  }
}
