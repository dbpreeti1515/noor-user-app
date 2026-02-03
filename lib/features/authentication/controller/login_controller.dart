import 'package:flutter/widgets.dart';
import 'package:get/state_manager.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_prefrence.dart';
import 'package:seer_app/features/authentication/models/login_model.dart';
import 'package:seer_app/features/authentication/repositories/auth_repository.dart';
import 'package:seer_app/utils/Api%20Constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';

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
    try {
      final Map<String, String> data = {
        ApiParams.key.phoneNumber: phoneController.value.international,
        ApiParams.key.password: passwordController.text.trim(),
      };
      debugPrint("data is -----------------login----------------$data");
      bool loginSuccess = false;
      loginSuccess = ApiResponseHandler.handleResponse(
        response: await _authRepository.login(data),
        context: context,
        onSuccess: (message, response) async {
          LoginDataModel authModel = LoginDataModel.fromJson(response.data);
          _userPreferences.saveTokens(response.token!);
          _userPreferences.setDriverId(authModel.sId ?? '');
          _userPreferences.setDriverName(authModel.fullName ?? '');
          print("data is -----------------login11----------------$authModel");
          print(
            "token is -----------------login-222---------------${authModel.sId}",
          );
          print(
            "token is -----------------login--333--------------${response.token}",
          );
          print(
            "token is -----------------login---444---------${authModel.fullName}",
          );
        },
      );
      return loginSuccess;
    } catch (e) {
      debugPrint("error is -----------------login----------------$e");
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
