import 'package:get/get.dart';

class SellerReg2Controller extends GetxController {
  final businessTypeOptions = [
    'Individual / Sole Proprietor',
    'Partnership',
    'Government Entity',
  ];
  final selectedBusinessType = ''.obs;

  void setBusinessType(String? value) {
    if (value != null) selectedBusinessType.value = value;
  }
}
