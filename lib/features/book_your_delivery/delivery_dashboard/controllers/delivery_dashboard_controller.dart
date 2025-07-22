import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DeliveryDashboardController extends GetxController {
  //------------------------------ Text Controllers ----------------
  final nameController = TextEditingController();
  final phoneController = TextEditingController();

  //------------------------------ Vehicle Selections ----------------
  /// Selected index from main vehicle list (horizontal)
  var selectedMainVehicleIndex = (-1).obs;

  /// Selected sub-category vehicle from bottom sheet
  var selectedSubVehicleIndex = (-1).obs;

  //------------------------------ Drop-Off Fields ----------------
  final dropOffList = <int>[].obs;

  //------------------------------ Lifecycle ----------------
  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  //------------------------------ Helper Functions ----------------

  /// Clear both selections (if needed)
  void clearSelections() {
    selectedMainVehicleIndex.value = -1;
    selectedSubVehicleIndex.value = -1;
  }

  /// Add drop-off field (if empty)
  void addDropOff() {
    if (dropOffList.isEmpty) {
      dropOffList.add(1);
    }
  }

  /// Remove specific drop-off
  void removeDropOff(int index) {
    dropOffList.remove(index);
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class DeliveryDashboardController extends GetxController {
//   @override
//   void dispose() {
//     nameController.dispose();
//     phoneController.dispose();
//     super.dispose();
//   }

//   //------------------------------controller----------------
//   final nameController = TextEditingController();
//   final phoneController = TextEditingController();

//   //--------------------------var /list selection----------
//   var selectedVehicleIndex = (-1).obs;
//   final dropOffList = <int>[].obs;

//   //---------------------------helper function----------------

//   // void selectVehicle(int index) {
//   //   selectedVehicleIndex.value = index;
//   // }

//   void clearSelection() {
//     selectedVehicleIndex.value = -1;
//   }

//   void addDropOff() {
//     if (dropOffList.isEmpty) {
//       dropOffList.add(1);
//     }
//   }

//   void removeDropOff(int index) {
//     dropOffList.remove(index);
//   }
// }
