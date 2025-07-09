import 'package:get/get.dart';

class BottomBarController extends GetxController {
  RxInt selectedIndex = 1.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }
}
