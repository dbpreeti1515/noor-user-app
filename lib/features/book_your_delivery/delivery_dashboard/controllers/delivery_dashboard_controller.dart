import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DeliveryDashboardController extends GetxController {
  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  //------------------------------controller----------------
  final nameController = TextEditingController();
  final phoneController = TextEditingController();

  //--------------------------var /list selection----------
  var selectedVehicleIndex = (-1).obs;
  final dropOffList = <int>[].obs;

  //---------------------------helper function----------------

  void selectVehicle(int index) {
    selectedVehicleIndex.value = index;
  }

  void clearSelection() {
    selectedVehicleIndex.value = -1;
  }

  void addDropOff() {
    if (dropOffList.length < 1) {
      dropOffList.add(1);
    }
  }

  void removeDropOff(int index) {
    dropOffList.remove(index);
  }
}
