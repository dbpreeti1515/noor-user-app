import 'package:get/get.dart';

class BottomBarController extends GetxController {
  RxInt selectedIndex = 1.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }
  // RxInt selectedIndex = 0.obs; // Tracks which tab is currently active
  // RxInt sectionType =
  //     0.obs; // Tracks the section type (0 for Delivery, 1 for Marketplace, 2 for Seller)
  // void changeIndex(int index) {
  //   selectedIndex.value = index; // Change active tab
  // }

  // void changeSection(int sectionIndex) {
  //   sectionType.value = sectionIndex;
  //   selectedIndex.value = 0; // Reset to the first tab when switching sections
  // }
}



  // RxInt selectedIndex = 1.obs;

  // void changeIndex(int index) {
  //   selectedIndex.value = index;
  // }