import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/model/vehicle_model.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/repositories/delivery_dash_repo.dart';
import 'package:seer_app/utils/Api%20Constants/api_params.dart';
import 'package:seer_app/utils/components/dateFormater/date_input_controller.dart';

class DeliveryDashboardController extends GetxController {
  ///------Rebuild-----------
  RxInt rebuildTrigger = 0.obs;

  void forceRebuild() {
    rebuildTrigger.value++;
  }

  ///-----------------Pickup Details-----------------
  final bidAmountController = TextEditingController().obs;
  final senderNameController = TextEditingController().obs;
  final senderPhoneController = PhoneController();
  final pickupDateController = DateInputController().obs;
  final pickupTimeController = TextEditingController().obs;
  final pickupLocationController = TextEditingController().obs;

  ///-----------------DropOff Details-----------------
  ///----1st-------
  final receiverNameController1 = TextEditingController().obs;
  final receiverPhoneController1 = PhoneController();
  final dropOffLocationController1 = TextEditingController().obs;
  final orderTypeController1 = TextEditingController().obs;
  final weightController1 = TextEditingController().obs;
  final lengthController1 = TextEditingController().obs;
  final widthController1 = TextEditingController().obs;
  final heightController1 = TextEditingController().obs;
  final descriptionController1 = TextEditingController().obs;

  ///----2nd-------
  final receiverNameController2 = TextEditingController().obs;
  final receiverPhoneController2 = PhoneController();
  final dropOffLocationController2 = TextEditingController().obs;
  final orderTypeController2 = TextEditingController().obs;
  final weightController2 = TextEditingController().obs;
  final lengthController2 = TextEditingController().obs;
  final widthController2 = TextEditingController().obs;
  final heightController2 = TextEditingController().obs;
  final descriptionController2 = TextEditingController().obs;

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
      dropOffList.add(2);
    }
  }

  void removeDropOff(int index) {
    dropOffList.remove(index);
  }

  void clearControllers() {
    senderNameController.value.clear();
    senderPhoneController.value = PhoneNumber(isoCode: IsoCode.IN, nsn: '');
    pickupDateController.value.textEditingController.clear();
    pickupTimeController.value.clear();
    pickupLocationController.value.clear();
    orderTypeController1.value.clear();
    weightController1.value.clear();
    lengthController1.value.clear();
    widthController1.value.clear();
    heightController1.value.clear();
    descriptionController1.value.clear();
    receiverNameController1.value.clear();
    receiverPhoneController1.value = PhoneNumber(isoCode: IsoCode.IN, nsn: '');
    dropOffLocationController1.value.clear();
    orderTypeController2.value.clear();
    weightController2.value.clear();
    lengthController2.value.clear();
    widthController2.value.clear();
    heightController2.value.clear();
    descriptionController2.value.clear();
    receiverNameController2.value.clear();
    receiverPhoneController2.value = PhoneNumber(isoCode: IsoCode.IN, nsn: '');
    dropOffLocationController2.value.clear();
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

  Future<void> createTrip() async {
    isLoading.value = true;
    try {
      final MapSD body = {
        ApiParams.key.vehicleType:
            vehicleList[selectedMainVehicleIndex.value].name,
        ApiParams.key.description: descriptionController1.value.text,
        ApiParams.key.currency: "﷼",
        ApiParams.key.totalDistance: 15.5,
        ApiParams.key.bidAmount: 550,
        ApiParams.key.pickupLocation: {
          ApiParams.key.location: pickupLocationController.value.text,
          ApiParams.key.coordinates: {
            ApiParams.key.type: "Point",
            ApiParams.key.coordinates: [75.8937, 22.7533],
          },
          ApiParams.key.name: senderNameController.value.text,
          ApiParams.key.phoneNumber: senderPhoneController.value.nsn,
          ApiParams.key.date:
              pickupDateController.value.textEditingController.text,
          ApiParams.key.time: pickupTimeController.value.text,
        },
        ApiParams.key.deliveryLocation: [
          {
            ApiParams.key.location: dropOffLocationController1.value.text,
            ApiParams.key.coordinates: {
              ApiParams.key.type: "Point",
              ApiParams.key.coordinates: [75.8839, 22.7244],
            },
            ApiParams.key.name: receiverNameController1.value.text,
            ApiParams.key.phoneNumber: receiverPhoneController1.value.nsn,
            ApiParams.key.orderType: orderTypeController1.value.text,
            ApiParams.key.approximateWeight: weightController1.value.text,
            ApiParams.key.dimensions: {
              ApiParams.key.length: lengthController1.value.text,
              ApiParams.key.width: widthController1.value.text,
              ApiParams.key.height: heightController1.value.text,
            },
            ApiParams.key.productDescription: descriptionController1.value.text,
          },
          {
            ApiParams.key.location: dropOffLocationController2.value.text,
            ApiParams.key.coordinates: {
              ApiParams.key.type: "Point",
              ApiParams.key.coordinates: [75.8647, 22.6926],
            },
            ApiParams.key.name: receiverNameController2.value.text,
            ApiParams.key.phoneNumber: receiverPhoneController2.value.nsn,
            ApiParams.key.orderType: orderTypeController2.value.text,
            ApiParams.key.approximateWeight: weightController2.value.text,
            ApiParams.key.dimensions: {
              ApiParams.key.length: lengthController2.value.text,
              ApiParams.key.width: widthController2.value.text,
              ApiParams.key.height: heightController2.value.text,
            },
            ApiParams.key.productDescription: descriptionController2.value.text,
          },
        ],
      };

      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: await repo.createTrip(body: body),
        onSuccess: (message, response) {
          final List list = response.data;
          log(list.toString());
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
