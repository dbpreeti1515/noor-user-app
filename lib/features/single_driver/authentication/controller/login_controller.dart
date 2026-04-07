// ignore_for_file: use_build_context_synchronously
import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/features/single_driver/authentication/model/user_model.dart';
import 'package:seer_app/features/single_driver/authentication/repositories/auth_repository.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';
import 'package:seer_app/utils/constants/enum.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/components/snackbar/app_snackbar.dart';
import 'package:seer_app/features/single_driver/profile/controller/change_language_controller.dart';

class LoginController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();
  final UserPreferences _userPreferences = UserPreferences();

  //------------------------------var/control-----------
  var isObscure = true.obs;
  var isChecked = false.obs;
  final phoneController = PhoneController(
    initialValue: PhoneNumber(isoCode: IsoCode.IN, nsn: ''),
  );
  final passwordController = TextEditingController();

  //------------------------------helper func-----------
  void togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }

  void toggleCheckbox() {
    isChecked.value = !isChecked.value;
  }

  //------------------------------------------api call for login------------------
  Future<void> login(BuildContext context) async {
    FullScreenLoader.show();
    String? token = await FirebaseMessaging.instance.getToken();
    try {
      final Map<String, String> data = {
        ApiParams.key.phoneNumber: phoneController.value.international,
        ApiParams.key.password: passwordController.text.trim(),
        ApiParams.key.role: UserRole.driver.name,
        ApiParams.key.deviceToken: token ?? "",
      };
      log("data is -----------------login----------------$data");
      ApiResponseHandler.handleResponse(
        response: await _authRepository.login(data),
        context: context,
        onSuccess: (message, response) async {
          UserModel authModel = UserModel.fromJson(response.data);
          _userPreferences.setDriverId(authModel.sId ?? '');
          _userPreferences.setDriverName(authModel.fullName ?? '');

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

          debugPrint(
            "token is -----------------login---444---------${authModel.fullName}",
          );
          if (response.token != null) {
            _userPreferences.saveTokens(response.token!);
          }

          if (authModel.isVerified == true) {
            debugPrint("home screen");
            if (context.mounted) {
              bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
              PermissionStatus locationStatus =
                  await Permission.location.status;

              if (serviceEnabled && locationStatus.isGranted) {
                context.goNamed(AppRoutes.accountVerification);
              } else {
                context.goNamed(AppRoutes.enableLocation);
              }
            } // context.pushReplacementNamed(RouteConstants.bottomBar);
          } else if (authModel.isVerified == false) {
            debugPrint("otp screen");
            context.pushNamed(
              AppRoutes.otpVerification,
              extra: {'number': phoneController.value.international},
            );
          } else {
            debugPrint("account not verified");
          }
          clearControllers();
        },
      );
    } catch (e) {
      AppSnackBar.showSnackbar(
        context: context,
        title: 'Error',
        message: 'Something went wrong. Please try again.',
        type: SnackbarType.error,
      );
      debugPrint("error is -----------------login----------------$e");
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
