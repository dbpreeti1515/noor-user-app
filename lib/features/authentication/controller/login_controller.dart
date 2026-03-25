import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/authentication/models/login_model.dart';
import 'package:seer_app/features/profile/controller/language_controller.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/features/authentication/repositories/auth_repository.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';
import 'package:seer_app/utils/constants/enum.dart';

class LoginController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();
  final UserPreferences _userPreferences = UserPreferences();

  //---------------------------------------var/control---------------------------
  var isObscure = true.obs;
  var isChecked = false.obs;
  PhoneController phoneController = PhoneController(
    initialValue: PhoneNumber(isoCode: IsoCode.IN, nsn: ''),
  );
  TextEditingController passwordController = TextEditingController();

  //------------------------------------------helper func------------------------
  void togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }

  void toggleCheckbox() {
    isChecked.value = !isChecked.value;
  }

  //------------------------------------------api call for login------------------
  Future<bool> login(BuildContext context) async {
    FullScreenLoader.show();
    String? token = await FirebaseMessaging.instance.getToken();

    try {
      final Map<String, String> data = {
        ApiParams.key.phoneNumber: phoneController.value.international,
        ApiParams.key.password: passwordController.text.trim(),
        ApiParams.key.role: UserType.customer.name,
        ApiParams.key.deviceToken: token ?? '',
      };
      log("data is -----------------login----------------$data");
      bool loginSuccess = false;
      final rsp = await _authRepository.login(data);
      if (!context.mounted) return false;
      loginSuccess = ApiResponseHandler.handleResponse(
        response: rsp,
        context: context,
        onSuccess: (message, response) async {
          LoginDataModel authModel = LoginDataModel.fromJson(response.data);
          _userPreferences.setUserId(authModel.sId ?? '');
          _userPreferences.setUserName(authModel.fullName ?? '');
          log(
            "name is -----------------login---444---------${authModel.fullName}",
          );
          log("id is -----------------login---444---------${authModel.sId}");

          if (authModel.language != null && authModel.language!.isNotEmpty) {
            if (Get.isRegistered<LanguageController>()) {
              Get.find<LanguageController>().updateLanguageLocally(
                authModel.language!,
              );
            } else {
              final langController = Get.put(LanguageController());
              langController.updateLanguageLocally(authModel.language!);
            }
          }
          if (response.token != null) {
            _userPreferences.saveTokens(response.token!);
          }

          if (authModel.isVerified == true) {
            log("home screen");
            context.pushReplacementNamed(RouteConstants.homescreen);
          } else if (authModel.isVerified == false) {
            log("otp screen");
            context.pushNamed(
              RouteConstants.otpVerification,
              extra: {'number': phoneController.value.international},
            );
          } else {
            log("account not verified");
          }
          clearControllers();
        },
      );
      return loginSuccess;
    } catch (e) {
      log("error is -----------------login----------------$e");
      return false;
    } finally {
      FullScreenLoader.stopLoading();
    }
  }

  //------------------------------------------- Clear Controllers-----------------
  void clearControllers() {
    phoneController.value = const PhoneNumber(isoCode: IsoCode.IN, nsn: '');
    passwordController.clear();
  }

  //----------------------------------------------dispose-------------------------
  @override
  void onClose() {
    phoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
