import 'dart:developer';

import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';
import 'package:get/state_manager.dart';
import 'package:go_router/go_router.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:seer_app/features/company_driver/data/repositories/auth_repository.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/utils/constants/enum.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';
import '../model/auth_model.dart';

class LoginController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();
  final UserPreferences _userPreferences = UserPreferences();

  //------------------------------var/control-----------
  var isObscure = true.obs;
  var isChecked = false.obs;
  PhoneController phoneNumber = PhoneController(
    initialValue: PhoneNumber(isoCode: IsoCode.IN, nsn: ''),
  );
  TextEditingController passwordController = TextEditingController();

  //------------------------------helper func-----------
  void togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }

  void toggleCheckbox() {
    isChecked.value = !isChecked.value;
  }

  //------------------------------------------api call for login------------------
  Future<bool> login(BuildContext context) async {
    final String token = await FirebaseMessaging.instance.getAPNSToken() ?? '';
    log('ðŸ”¥ Firebase token: $token');
    FullScreenLoader.show();
    try {
      final Map<String, String> data = {
        ApiParams.key.phoneNumber:
            '+${phoneNumber.value.countryCode}${phoneNumber.value.nsn}',
        ApiParams.key.password: passwordController.text.trim(),
        ApiParams.key.deviceToken: token,
        ApiParams.key.role: UserType.driver.name,
      };
      log("data is -----------------login----------------$data");
      bool loginSuccess = false;
      loginSuccess = ApiResponseHandler.handleResponse(
        response: await _authRepository.login(data),
        context: context,
        onSuccess: (message, response) async {
          AuthDataModel authModel = AuthDataModel.fromJson(response.data);
          _userPreferences.setDriverId(authModel.sId ?? '');
          _userPreferences.setDriverName(authModel.fullName ?? '');
          if (response.token != null) {
            _userPreferences.saveTokens(response.token!);
          }

          if (authModel.isVerified == true) {
            log("home screen");
            bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
            PermissionStatus locationStatus = await Permission.location.status;

            if (context.mounted) {
              if (serviceEnabled && locationStatus.isGranted) {
                context.pushReplacementNamed(AppRoutes.accountVerification);
              } else {
                context.pushReplacementNamed(AppRoutes.enableLocation);
              }
            }
          } else if (authModel.isVerified == false) {
            log("otp screen");
            context.pushNamed(
              AppRoutes.otpVerification,
              extra: {
                'origin': 'verification',
                'phoneNumber':
                    '+${phoneNumber.value.countryCode}${phoneNumber.value.nsn}',
              },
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

  void clearControllers() {
    phoneNumber.value = const PhoneNumber(isoCode: IsoCode.IN, nsn: '');
    passwordController.clear();
  }

  //----------------------------------------------dispose-------------------------
  @override
  void onClose() {
    phoneNumber.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
