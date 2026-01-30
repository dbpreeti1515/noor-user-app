import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/utils/components/dateFormater/date_input_controller.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class DeliveryDashboardController extends GetxController {
  // ----------------------------- TextField Controllers ----------------
  final senderNameController = TextEditingController();
  final senderPhoneController = TextEditingController();
  final pickupDateController = DateInputController();
  final pickupTimeController = TextEditingController();
  final pickupLocationController = TextEditingController();

  final orderTypeController = TextEditingController();
  final weightController = TextEditingController();
  final lengthController = TextEditingController();
  final widthController = TextEditingController();
  final heightController = TextEditingController();
  final descriptionController = TextEditingController();

  //------------------------------ Vehicle Selections ----------------
  final subVehicles = [
    {
      'title': 'Light Truck',
      'desc': 'Up to 5 tons, 15m³\n6m x 2.5m x 2m',
      'image': AppSvg.truck,
    },
    {
      'title': 'Light Truck',
      'desc': 'Up to 5 tons, 15m³\n6m x 2.5m x 2m',
      'image': AppSvg.van,
    },
    {
      'title': 'Light Truck',
      'desc': 'Up to 5 tons, 15m³\n6m x 2.5m x 2m',
      'image': AppSvg.truck,
    },
  ];

  final List<Map<String, String>> vehicleList = [
    {'title': 'Tanker Truck', 'image': AppSvg.truck},
    {'title': 'Refrigerated Van', 'image': AppSvg.van},
    {'title': 'FlatBed Truck', 'image': AppSvg.truck},
    {'title': 'Box Truck', 'image': AppSvg.van},
  ];

  /// Selected index from main vehicle list (horizontal)
  var selectedMainVehicleIndex = (-1).obs;

  /// Selected sub-category vehicle from bottom sheet
  var selectedSubVehicleIndex = (-1).obs;

  /// Whether the user has confirmed their vehicle selection
  var isVehicleConfirmed = false.obs;

  //------------------------------ Drop-Off Fields ----------------
  final dropOffList = <int>[].obs;

  //------------------------------ Helper Functions ----------------

  /// Select a main vehicle category and reset sub-vehicle selection
  void selectMainVehicle(int index) {
    selectedMainVehicleIndex.value = index;
    selectedSubVehicleIndex.value = -1;
    isVehicleConfirmed.value = false;
  }

  /// Confirm the selection
  void confirmVehicle() {
    if (selectedSubVehicleIndex.value != -1) {
      isVehicleConfirmed.value = true;
    }
  }

  /// Reset selection to allow changing vehicle
  void changeVehicle() {
    selectedMainVehicleIndex.value = -1;
    selectedSubVehicleIndex.value = -1;
    isVehicleConfirmed.value = false;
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

  /// Clear all form controllers
  void clearControllers() {
    senderNameController.clear();
    senderPhoneController.clear();
    pickupDateController.textEditingController.clear();
    pickupTimeController.clear();
    pickupLocationController.clear();
    orderTypeController.clear();
    weightController.clear();
    lengthController.clear();
    widthController.clear();
    heightController.clear();
    descriptionController.clear();
  }

  @override
  void onClose() {
    senderNameController.dispose();
    senderPhoneController.dispose();
    pickupDateController.dispose();
    pickupTimeController.dispose();
    pickupLocationController.dispose();
    orderTypeController.dispose();
    weightController.dispose();
    lengthController.dispose();
    widthController.dispose();
    heightController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
