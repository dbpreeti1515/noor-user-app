import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:seer_app/features/single_driver/common/common_controllers/vehicle_type_controller.dart';
import 'package:seer_app/features/single_driver/common/common_models/vehicle_model.dart';
import 'package:seer_app/utils/components/dropdown/custom_dropdown.dart';

class VehicleInfoController extends GetxController {
  // **************************** Controllers ******************************
  final VehicleTypeController vehicleController = Get.put(
    VehicleTypeController(),
  );

  final vehicleTypeController = ExpandedDropdownController();
  final subVehicleTypeController = ExpandedDropdownController();
  final vehicleNumberController = TextEditingController();
  final vehicleRegistrationNumberController = TextEditingController();
  final drivingLicenseNumberController = TextEditingController();
  final vehicleInsuranceNumberController = TextEditingController();

  // **************************** RxVariables ******************************
  final RxList<String> vehicleTypeList = <String>[].obs;
  final RxList<String> subVehicleTypeList = <String>[].obs;

  // final RxList<File> vehiclePhotos = <File>[].obs;
  final Rx<File?> vehiclePhotos = Rx<File?>(null);
  final Rx<File?> licensePhotoFront = Rx<File?>(null);
  final Rx<File?> licensePhotoBack = Rx<File?>(null);

  // image urls
  final RxString vehiclePhotosUrl = ''.obs;
  final RxString licensePhotoFrontUrl = ''.obs;
  final RxString licensePhotoBackUrl = ''.obs;

  // **************************** Method for selecting photos ******************************
  Future<void> pickvehiclePhotos(ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source);
    if (picked != null) {
      vehiclePhotos.value = File(picked.path);
    }
  }

  Future<void> pickLicensePhotoFront(ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source);
    if (picked != null) {
      licensePhotoFront.value = File(picked.path);
    }
  }

  Future<void> pickLicensePhotoBack(ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source);
    if (picked != null) {
      licensePhotoBack.value = File(picked.path);
    }
  }

  // **************************** Method for removing photos ******************************
  void removeVehiclePhoto() {
    vehiclePhotos.value = null;
  }

  void removeLicensePhotoFront() {
    licensePhotoFront.value = null;
  }

  void removeLicensePhotoBack() {
    licensePhotoBack.value = null;
  }

  @override
  void onClose() {
    vehicleTypeController.dispose();
    vehicleNumberController.dispose();
    vehicleRegistrationNumberController.dispose();
    drivingLicenseNumberController.dispose();
    vehicleInsuranceNumberController.dispose();
    super.onClose();
  }

  // **************************** Widget LifeCycle ****************************
  @override
  void onInit() {
    super.onInit();

    if (vehicleController.vehicleTypeList.isNotEmpty) {
      vehicleTypeList.assignAll(
        vehicleController.vehicleTypeList
            .map((e) => e.name ?? '')
            .where((e) => e.isNotEmpty)
            .toList(),
      );
    }

    // Populate vehicle type list when vehicleController finishes loading
    ever(vehicleController.vehicleTypeList, (List<VehicleModel> list) {
      vehicleTypeList.assignAll(
        list.map((e) => e.name ?? '').where((e) => e.isNotEmpty).toList(),
      );
    });

    // Listen to vehicle type selection changes
    ever(vehicleTypeController.valueSelected, (String vehicleName) {
      if (vehicleName.isNotEmpty) {
        onVehicleTypeSelected(vehicleName);
      }
    });

    // Listen to sub-vehicle selection changes
    ever(subVehicleTypeController.valueSelected, (String subVehicleName) {
      if (subVehicleName.isNotEmpty) {
        // Handle sub-vehicle selection if needed
      }
    });
  }

  void onVehicleTypeSelected(String vehicleName) {
    // Find the selected vehicle model
    final selectedVehicle = vehicleController.vehicleTypeList.firstWhereOrNull(
      (element) => element.name == vehicleName,
    );

    if (selectedVehicle != null && selectedVehicle.truckDetails != null) {
      // Populate sub-vehicle types
      subVehicleTypeList.assignAll(
        selectedVehicle.truckDetails!
            .map((e) {
              final String name = e.name ?? '';
              final String load = e.maximumLoad ?? '';
              if (name.isEmpty) return '';
              if (load.isNotEmpty) return '$name - $load';
              return name;
            })
            .where((name) => name.isNotEmpty)
            .toList(),
      );
      // Reset sub-vehicle selection
      subVehicleTypeController.valueSelected.value = '';
    } else {
      subVehicleTypeList.clear();
      subVehicleTypeController.valueSelected.value = '';
    }
  }
}











