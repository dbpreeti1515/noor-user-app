import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/model/vehicle_model.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/repositories/delivery_dash_repo.dart';
import 'package:seer_app/utils/components/dateFormater/date_input_controller.dart';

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

  //------------------------------ Rx Variables ----------------
  final vehicleList = <VehicleModel>[].obs;
  final subVehicleList = <TruckDetails>[].obs;

  var selectedMainVehicleIndex = (-1).obs;
  var selectedSubVehicleIndex = (-1).obs;
  var isVehicleConfirmed = false.obs;
  final dropOffList = <int>[].obs;
  final RxBool isLoading = false.obs;

  //------------------------------ Helper Functions ----------------

  /// Select a main vehicle category and reset sub-vehicle selection
  void selectMainVehicle(int index) {
    selectedMainVehicleIndex.value = index;
    selectedSubVehicleIndex.value = -1;

    final vehicle = vehicleList[index];

    // Assign sub vehicles
    subVehicleList.assignAll(vehicle.truckDetails ?? []);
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

  void addDropOff() {
    if (dropOffList.isEmpty) {
      dropOffList.add(1);
    }
  }

  void removeDropOff(int index) {
    dropOffList.remove(index);
  }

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

  // ************************ Api Services ************************
  final DeliveryDashRepo repo = DeliveryDashRepo();

  // ************************ Api Calls ************************
  Future<void> getVehicleTypes() async {
    isLoading.value = true;
    try {
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: await repo.getVehicleTypes(),
        onSuccess: (message, response) {
          final List list = response.data;
          log(list.toString());

          vehicleList.assignAll(
            list.map((e) => VehicleModel.fromJson(e)).toList(),
          );
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ************************* App Cycle ************************
  @override
  void onInit() {
    super.onInit();
    getVehicleTypes();
  }
}
