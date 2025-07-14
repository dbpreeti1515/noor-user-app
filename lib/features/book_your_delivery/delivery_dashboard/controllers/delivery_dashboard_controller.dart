import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DeliveryDashboardController extends GetxController {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  var dropOffList = <int>[0].obs;

  void addDropOff() {
    dropOffList.add(dropOffList.length); // unique index
  }

  void removeDropOff(int index) {
    dropOffList.remove(index);
  }
}
