import 'package:flutter/cupertino.dart';
import 'package:get/state_manager.dart';

class PaymentController extends GetxController {
  final emailController = TextEditingController();
  final textController = TextEditingController();
  final dateController = TextEditingController();
  final cvcController = TextEditingController();
  final nameController = TextEditingController();
  final address1Controller = TextEditingController();
  final address2Controller = TextEditingController();
  final suburbController = TextEditingController();
  final cityController = TextEditingController();
  final postalCodeController = TextEditingController();

  // Dropdown values
  final List<String> countries = ['USA', 'India', 'UK'];
  final List<String> states = ['State', 'California', 'New York', 'Texas'];

  String selectedCountry = 'USA';
  String selectedState = 'State';

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    textController.dispose();
    dateController.dispose();
    cvcController.dispose();
    nameController.dispose();
    address1Controller.dispose();
    address2Controller.dispose();
    suburbController.dispose();
    cityController.dispose();
    postalCodeController.dispose();
  }
}
