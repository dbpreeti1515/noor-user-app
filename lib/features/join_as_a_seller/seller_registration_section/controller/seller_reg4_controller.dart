import 'package:get/get.dart';

class SellerReg4Controller extends GetxController {
  final isChecked = false.obs;

  toggleCheckbox() {
    isChecked.value = !isChecked.value;
  }
}
