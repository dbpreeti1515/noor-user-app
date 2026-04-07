import 'package:get/get.dart';

enum BottomTabIndex { home, booking, earning, profile }

class BottomBarController extends GetxController {
  RxInt selectedIndex = 0.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }

  @override
  void onInit() {
    selectedIndex.value = 0;
    super.onInit();
  }
}









