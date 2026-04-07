import 'package:get/get.dart';

class CustomerBottomBarController extends GetxController {
  RxInt selectedIndex = 1.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }

  @override
  void onInit() {
    selectedIndex.value = 1;
    super.onInit();
  }
}






