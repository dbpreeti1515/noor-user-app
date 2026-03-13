import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/data/datasources/local/user_prefrence.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/controller/bidding_screen_controller.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/model/order_type_model.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/model/trip_model.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/model/vehicle_model.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/repositories/delivery_dash_repo.dart';
import 'package:seer_app/features/bottom_bar/controller/bottom_bar_controller.dart';
import 'package:seer_app/utils/Api%20Constants/api_params.dart';
import 'package:seer_app/utils/components/dateFormater/date_input_controller.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/components/alert dialoge/custom_alert_dialoge.dart';

class DeliveryDashboardController extends GetxController {
  final UserPreferences userPreferences = UserPreferences();

  TripModel tripModel = TripModel();

  ///------Rebuild-----------
  RxInt rebuildTrigger = 0.obs;

  void forceRebuild() {
    rebuildTrigger.value++;
  }

  ///-----------------Pickup Details-----------------
  final formKey = GlobalKey<FormState>();
  RxBool hasAmountError = false.obs;
  RxBool hasCurrencyError = false.obs;

  final bidAmountController = TextEditingController().obs;
  final selectedCurrency = "SAR".obs;
  final List<String> currencyList = ["SAR", "AED", "USD", "INR", "KWD"];

  final senderNameController = TextEditingController().obs;
  final senderPhoneController = PhoneController(
    initialValue: PhoneNumber(isoCode: IsoCode.IN, nsn: ''),
  );
  final pickupDateController = DateInputController().obs;
  final pickupTimeController = TextEditingController().obs;
  final pickupLocationController = TextEditingController().obs;

  ///-----------------DropOff Details-----------------
  ///----1st-------
  final receiverNameController1 = TextEditingController().obs;
  final receiverPhoneController1 = PhoneController(
    initialValue: PhoneNumber(isoCode: IsoCode.IN, nsn: ''),
  );
  final dropOffLocationController1 = TextEditingController().obs;
  final orderTypeController1 = TextEditingController().obs;
  final weightController1 = TextEditingController().obs;
  final lengthController1 = TextEditingController().obs;
  final widthController1 = TextEditingController().obs;
  final heightController1 = TextEditingController().obs;
  final descriptionController1 = TextEditingController().obs;

  ///----2nd-------
  final receiverNameController2 = TextEditingController().obs;
  final receiverPhoneController2 = PhoneController(
    initialValue: PhoneNumber(isoCode: IsoCode.IN, nsn: ''),
  );
  final dropOffLocationController2 = TextEditingController().obs;
  final orderTypeController2 = TextEditingController().obs;
  final weightController2 = TextEditingController().obs;
  final lengthController2 = TextEditingController().obs;
  final widthController2 = TextEditingController().obs;
  final heightController2 = TextEditingController().obs;
  final descriptionController2 = TextEditingController().obs;

  ///---------------------get trip--------------
  RxString savedTripId = ''.obs;

  Future<void> loadTripId() async {
    final id = await userPreferences.getTripId();
    savedTripId.value = id ?? '';
  }

  //------------------------------ Rx Variables ----------------
  final vehicleList = <VehicleModel>[].obs;
  final subVehicleList = <TruckDetails>[].obs;
  final RxList<OrderType> orderTypeList = <OrderType>[].obs;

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

  bool hasSecondDropOffDetails() {
    return receiverNameController2.value.text.trim().isNotEmpty ||
        receiverPhoneController2.value.nsn.trim().isNotEmpty ||
        dropOffLocationController2.value.text.trim().isNotEmpty ||
        orderTypeController2.value.text.trim().isNotEmpty ||
        weightController2.value.text.trim().isNotEmpty ||
        lengthController2.value.text.trim().isNotEmpty ||
        widthController2.value.text.trim().isNotEmpty ||
        heightController2.value.text.trim().isNotEmpty ||
        descriptionController2.value.text.trim().isNotEmpty;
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
    changeVehicle();
    dropOffList.clear();
    bidAmountController.value.clear();
  }

  // --- Validation Getters ---

  bool get isPickupValid {
    return senderNameController.value.text.trim().isNotEmpty &&
        senderPhoneController.value.nsn.trim().isNotEmpty &&
        pickupDateController.value.textEditingController.text
            .trim()
            .isNotEmpty &&
        pickupTimeController.value.text.trim().isNotEmpty &&
        pickupLocationController.value.text.trim().isNotEmpty;
  }

  bool get isDropOff1Valid {
    return receiverNameController1.value.text.trim().isNotEmpty &&
        receiverPhoneController1.value.nsn.trim().isNotEmpty &&
        dropOffLocationController1.value.text.trim().isNotEmpty &&
        orderTypeController1.value.text.trim().isNotEmpty &&
        weightController1.value.text.trim().isNotEmpty &&
        lengthController1.value.text.trim().isNotEmpty &&
        widthController1.value.text.trim().isNotEmpty &&
        heightController1.value.text.trim().isNotEmpty;
  }

  bool get isDropOff2Valid {
    if (dropOffList.isEmpty) return true;
    return receiverNameController2.value.text.trim().isNotEmpty &&
        receiverPhoneController2.value.nsn.trim().isNotEmpty &&
        dropOffLocationController2.value.text.trim().isNotEmpty &&
        orderTypeController2.value.text.trim().isNotEmpty &&
        weightController2.value.text.trim().isNotEmpty &&
        lengthController2.value.text.trim().isNotEmpty &&
        widthController2.value.text.trim().isNotEmpty &&
        heightController2.value.text.trim().isNotEmpty;
  }

  bool get isFormValid {
    return isPickupValid &&
        isDropOff1Valid &&
        isDropOff2Valid &&
        isVehicleConfirmed.value;
  }

  // ************************ Api Services ************************
  final DeliveryDashRepo repo = DeliveryDashRepo();

  // ************************ Api Calls ************************
  Future<void> getOrderTypes() async {
    isLoading.value = true;
    try {
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: await repo.getOrderTypes(),
        onSuccess: (message, response) {
          final List list = response.data is List ? response.data : [];
          log("Order Types List: $list");

          orderTypeList.assignAll(
            list.map((e) => OrderType.fromJson(e)).toList(),
          );
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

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

  void validateAndNavigateToReview(BuildContext context) {
    // 1. Check if form is completely valid
    if (!isFormValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please complete all required fields')),
      );
      return;
    }

    // 2. Check if a trip is already pending using BiddingController
    // This requires BiddingController to be initialized (which it should be if savedTripId had data)
    try {
      if (Get.isRegistered<BiddingController>()) {
        final biddingController = Get.find<BiddingController>();
        final tripStatus = biddingController.tripData.value?.status;

        // If trip status is pending and timer is still running
        if (tripStatus == 'pending' &&
            biddingController.isBiddingAvailable.value) {
          showPendingTripDialog(context);
          return;
        }
      }
    } catch (e) {
      log("Error checking active trip status: $e");
    }

    // 3. If valid and no pending trips, navigate to review booking screen
    context.pushNamed(RouteConstants.homeReviewBooking);
  }

  void showPendingTripDialog(BuildContext context) {
    CustomAlertPopup.showCustomAlertPopup(
      context: context,
      isSingle: true,
      title: L10n.tr.alert,
      titleColor: AppColor.redAlert,
      description:
          'You already have a trip in progress. Please wait until bidding closes to create a new one.',
      onTapText: "Ok",
      onTap: () {
        Navigator.of(context).pop();
      },
      icon: Icons.info_outline,
    );
  }

  void validateAndSubmit(BuildContext context) {
    bool isValid = true;

    // Validate Amount Field
    if (!formKey.currentState!.validate()) {
      hasAmountError.value = true;
      isValid = false;
    } else {
      hasAmountError.value = false;
    }

    // Validate Currency Dropdown
    if (selectedCurrency.value.isEmpty || selectedCurrency.value == 'Select') {
      hasCurrencyError.value = true;
      isValid = false;
    } else {
      hasCurrencyError.value = false;
    }

    // Proceed if everything is valid
    if (isValid) {
      createTrip(context);
    }
  }

  Future<void> createTrip(BuildContext context) async {
    isLoading.value = true;
    try {
      String apiDate = pickupDateController.value.textEditingController.text;
      if (apiDate.isNotEmpty) {
        final dateParts = apiDate.split('-');
        if (dateParts.length == 3) {
          apiDate = "${dateParts[2]}-${dateParts[1]}-${dateParts[0]}";
        }
      }

      final List<MapSD> deliveryLocation = [];

      String mapOrderType(String displayType) {
        final orderType = orderTypeList.firstWhereOrNull(
          (e) => e.label == displayType,
        );
        if (orderType != null) return orderType.value ?? displayType;
        return displayType.toLowerCase();
      }

      final MapSD drop1 = {
        ApiParams.key.location: dropOffLocationController1.value.text,
        ApiParams.key.coordinates: {
          ApiParams.key.lat: "75.8839",
          ApiParams.key.long: "22.7244",
        },
        ApiParams.key.name: receiverNameController1.value.text,
        ApiParams.key.phoneNumber: receiverPhoneController1.value.international,
        ApiParams.key.orderType: mapOrderType(orderTypeController1.value.text),
        ApiParams.key.approximateWeight:
            num.tryParse(weightController1.value.text) ?? 0.0,
        ApiParams.key.dimensions: {
          ApiParams.key.length: num.tryParse(lengthController1.value.text) ?? 0,
          ApiParams.key.width: num.tryParse(widthController1.value.text) ?? 0,
          ApiParams.key.height: num.tryParse(heightController1.value.text) ?? 0,
        },
        ApiParams.key.productDescription: descriptionController1.value.text,
      };
      log(
        "@@@@@@@@@@@@@@@@@@@@@@@@@@11111111111111111111111111111111111111 ${drop1.toString()}",
      );
      deliveryLocation.add(drop1);

      final bool shouldSendSecondDropOff =
          dropOffList.isNotEmpty && hasSecondDropOffDetails();

      if (shouldSendSecondDropOff) {
        final MapSD drop2 = {
          ApiParams.key.location: dropOffLocationController2.value.text,
          ApiParams.key.coordinates: {
            ApiParams.key.lat: "75.8647",
            ApiParams.key.long: "22.6926",
          },
          ApiParams.key.name: receiverNameController2.value.text,
          ApiParams.key.phoneNumber:
              receiverPhoneController2.value.international,
          ApiParams.key.orderType: mapOrderType(
            orderTypeController2.value.text,
          ),
          ApiParams.key.approximateWeight:
              num.tryParse(weightController2.value.text) ?? 0.0,
          ApiParams.key.dimensions: {
            ApiParams.key.length:
                num.tryParse(lengthController2.value.text) ?? 0,
            ApiParams.key.width: num.tryParse(widthController2.value.text) ?? 0,
            ApiParams.key.height:
                num.tryParse(heightController2.value.text) ?? 0,
          },
          ApiParams.key.productDescription: descriptionController2.value.text,
          // {
          //   "en": descriptionController2.value.text,
          //   "ar": descriptionController2.value.text,
          //   "ur": descriptionController2.value.text,
          // },
        };
        log(
          "@@@@@@@@@@@@@@@@@@@@@@@@@@22222222222222222222222222222222222222 ${drop2.toString()}",
        );
        deliveryLocation.add(drop2);
      }

      // 3. Prepare Trip Body
      final String selectedVehicleId =
          selectedSubVehicleIndex.value != -1
              ? subVehicleList[selectedSubVehicleIndex.value].sId ?? ""
              : vehicleList[selectedMainVehicleIndex.value].sId ?? "";

      final MapSD body = {
        ApiParams.key.truck: selectedVehicleId,
        // ApiParams.key.description: "Delivery of furniture to two locations",
        ApiParams.key.currency: selectedCurrency.value,
        ApiParams.key.totalDistance: 5.5, //temp const set

        ApiParams.key.bidAmount:
            num.tryParse(bidAmountController.value.text) ?? 0,
        ApiParams.key.pickupLocation: {
          ApiParams.key.location: pickupLocationController.value.text,
          ApiParams.key.coordinates: {
            ApiParams.key.lat: "75.8937",
            ApiParams.key.long: "22.7533",
          },
          ApiParams.key.name: senderNameController.value.text,
          ApiParams.key.phoneNumber: senderPhoneController.value.international,
          ApiParams.key.date: apiDate,
          ApiParams.key.time: pickupTimeController.value.text,
        },
        ApiParams.key.deliveryLocation: deliveryLocation,
      };
      log("@@@@@@@@@@@@@@@@@@@@@@@@@@ ${body.toString()}");
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: true,
        successSnackbarHide: false,
        response: await repo.createTrip(body: body),
        onSuccess: (message, response) async {
          final tripId = response.data['_id'];
          await userPreferences.setTripId(tripId);
          savedTripId.value = tripId;
          log("Trip Created Success: ${response.data}");
          clearControllers();

          final biddingController = Get.find<BiddingController>();
          final bottomBarController = Get.find<BottomBarController>();

          biddingController.isBiddingAvailable.value = true;
          biddingController.getTripDetails(tripId);
          bottomBarController.changeIndex(3);
          biddingController.startTimer();
          if (context.mounted) {
            context.pop();
          }
        },
      );
    } catch (e) {
      log("Create Trip Error: ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }

  // ************************* App Cycle ************************
  @override
  void onInit() {
    super.onInit();
    getOrderTypes();
    getVehicleTypes();
    loadTripId();
  }
}
