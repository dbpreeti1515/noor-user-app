import 'package:get/get.dart';
import 'package:phone_form_field/phone_form_field.dart';

class ForgotPasswordController extends GetxController {
  PhoneController phoneController = PhoneController(
    initialValue: PhoneNumber(isoCode: IsoCode.IN, nsn: ''),
  );

  void clearController() {
    phoneController.value = PhoneNumber(isoCode: IsoCode.IN, nsn: '');
  }
}
