import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/features/common/common_controllers/current_user_controller.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/bidding_section/controller/Customer_bidding_screen_controller.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/model/order_type_model.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/model/trip_model.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/model/vehicle_model.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/repositories/customer_delivery_dash_repo.dart';
import 'package:seer_app/features/customer_app/bottom_bar/controller/bottom_bar_controller.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/views/widgets/pending_trip_dialog.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/date_formatter/date_input_controller.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

// Controller managing the delivery dashboard, vehicle selection, and trip creation
class DeliveryDashboardController extends GetxController {
  //------------------------------------------properties----------------------------------
  final UserPreferences userPreferences = UserPreferences();
  final CurrentUserController currentUserController =
      Get.find<CurrentUserController>();
  final CustomerDeliveryDashRepo _repo = CustomerDeliveryDashRepo();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  //------------------------------------------variables & observables---------------------
  final TripModel tripModel = TripModel();
  final RxInt rebuildTrigger = 0.obs;
  final RxBool isLoading = false.obs;
  final RxBool hasAmountError = false.obs;
  final RxBool hasCurrencyError = false.obs;
  final RxString savedTripId = ''.obs;

  // Vehicle Selection Variables
  final RxList<VehicleModel> vehicleList = <VehicleModel>[].obs;
  final RxList<TruckDetails> subVehicleList = <TruckDetails>[].obs;
  final RxInt selectedMainVehicleIndex = (-1).obs;
  final RxInt selectedSubVehicleIndex = (-1).obs;
  final RxBool isVehicleConfirmed = false.obs;

  // Form Field Controllers
  final Rx<TextEditingController> bidAmountController =
      TextEditingController().obs;
  final Rx<TextEditingController> senderNameController =
      TextEditingController().obs;
  final PhoneController senderPhoneController = PhoneController(
    initialValue: const PhoneNumber(isoCode: IsoCode.SA, nsn: ''),
  );
  final Rx<DateInputController> pickupDateController =
      DateInputController().obs;
  final Rx<TextEditingController> pickupTimeController =
      TextEditingController().obs;
  final Rx<TextEditingController> pickupLocationController =
      TextEditingController().obs;

  // Drop-Off 1 Controllers
  final Rx<TextEditingController> receiverNameController1 =
      TextEditingController().obs;
  final PhoneController receiverPhoneController1 = PhoneController(
    initialValue: const PhoneNumber(isoCode: IsoCode.SA, nsn: ''),
  );
  final Rx<TextEditingController> dropOffLocationController1 =
      TextEditingController().obs;
  final Rx<TextEditingController> orderTypeController1 =
      TextEditingController().obs;
  final Rx<TextEditingController> weightController1 =
      TextEditingController().obs;
  final Rx<TextEditingController> lengthController1 =
      TextEditingController().obs;
  final Rx<TextEditingController> widthController1 =
      TextEditingController().obs;
  final Rx<TextEditingController> heightController1 =
      TextEditingController().obs;
  final Rx<TextEditingController> descriptionController1 =
      TextEditingController().obs;

  // Drop-Off 2 Controllers
  final RxList<int> dropOffList = <int>[].obs;
  final Rx<TextEditingController> receiverNameController2 =
      TextEditingController().obs;
  final PhoneController receiverPhoneController2 = PhoneController(
    initialValue: const PhoneNumber(isoCode: IsoCode.SA, nsn: ''),
  );
  final Rx<TextEditingController> dropOffLocationController2 =
      TextEditingController().obs;
  final Rx<TextEditingController> orderTypeController2 =
      TextEditingController().obs;
  final Rx<TextEditingController> weightController2 =
      TextEditingController().obs;
  final Rx<TextEditingController> lengthController2 =
      TextEditingController().obs;
  final Rx<TextEditingController> widthController2 =
      TextEditingController().obs;
  final Rx<TextEditingController> heightController2 =
      TextEditingController().obs;
  final Rx<TextEditingController> descriptionController2 =
      TextEditingController().obs;
  final RxList<OrderType> orderTypeList = <OrderType>[].obs;

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onInit() {
    super.onInit();
    _loadUserData();
    getOrderTypes();
    getVehicleTypes();
    loadTripId();
    ever(currentUserController.userModel, (user) {
      if (user != null && user.sId != null) {
        senderNameController.value.text = user.fullName ?? "";
        senderPhoneController.value = PhoneNumber.parse(user.phoneNumber ?? '');
      }
    });
  }

  void _loadUserData() {
    final currentUser = currentUserController.userModel.value;
    if (currentUser != null && currentUser.sId != null) {
      senderNameController.value.text = currentUser.fullName ?? "";
      senderPhoneController.value = PhoneNumber.parse(
        currentUser.phoneNumber ?? '',
      );
    }
  }

  @override
  void onClose() {
    bidAmountController.value.dispose();
    senderNameController.value.dispose();
    senderPhoneController.dispose();
    pickupDateController.value.textEditingController.dispose();
    pickupTimeController.value.dispose();
    pickupLocationController.value.dispose();
    receiverNameController1.value.dispose();
    receiverPhoneController1.dispose();
    dropOffLocationController1.value.dispose();
    orderTypeController1.value.dispose();
    weightController1.value.dispose();
    lengthController1.value.dispose();
    widthController1.value.dispose();
    heightController1.value.dispose();
    descriptionController1.value.dispose();
    receiverNameController2.value.dispose();
    receiverPhoneController2.dispose();
    dropOffLocationController2.value.dispose();
    orderTypeController2.value.dispose();
    weightController2.value.dispose();
    lengthController2.value.dispose();
    widthController2.value.dispose();
    heightController2.value.dispose();
    descriptionController2.value.dispose();
    super.onClose();
  }

  //------------------------------------------ui related methods--------------------------
  void forceRebuild() => rebuildTrigger.value++;
  void selectMainVehicle(int index) {
    selectedMainVehicleIndex.value = index;
    selectedSubVehicleIndex.value = -1;
    subVehicleList.assignAll(vehicleList[index].truckDetails ?? []);
  }

  void confirmVehicle() {
    if (selectedSubVehicleIndex.value != -1) isVehicleConfirmed.value = true;
  }

  void changeVehicle() {
    selectedMainVehicleIndex.value = -1;
    selectedSubVehicleIndex.value = -1;
    isVehicleConfirmed.value = false;
  }

  void addDropOff() {
    if (dropOffList.isEmpty) dropOffList.add(2);
  }

  void removeDropOff(int index) => dropOffList.remove(index);

  void validateAndNavigateToReview(BuildContext context) {
    if (!isFormValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please complete all required fields')),
      );
      return;
    }

    try {
      if (Get.isRegistered<CustomerBiddingController>()) {
        final biddingController = Get.find<CustomerBiddingController>();
        final tripStatus = biddingController.tripData.value?.status;
        if (tripStatus == 'pending' &&
            biddingController.isBiddingAvailable.value) {
          showPendingTripDialog(context);
          return;
        }
      }
    } catch (e) {
      debugPrint("Error checking active trip status: $e");
    }
    context.pushNamed(RouteConstants.customerHomeReviewBookingScreen);
  }

  void showPendingTripDialog(BuildContext context) =>
      PendingTripDialog.show(context);

  void validateAndSubmit(BuildContext context) {
    if (formKey.currentState!.validate()) {
      hasAmountError.value = false;
      createTrip(context);
    } else {
      hasAmountError.value = true;
    }
  }

  //------------------------------------------business logic functions--------------------
  Future<void> loadTripId() async {
    final id = await userPreferences.getTripId();
    savedTripId.value = id ?? '';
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

  // Validation Getters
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

  bool get isFormValid =>
      isPickupValid &&
      isDropOff1Valid &&
      isDropOff2Valid &&
      isVehicleConfirmed.value;

  bool get shouldShowVehicleWarning =>
      pickupLocationController.value.text.trim().isNotEmpty &&
      dropOffLocationController1.value.text.trim().isNotEmpty &&
      !isVehicleConfirmed.value;

  //------------------------------------------api call functions--------------------------
  Future<void> getOrderTypes() async {
    isLoading.value = true;
    try {
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: await _repo.getOrderTypes(),
        onSuccess: (message, response) {
          final List list = response.data is List ? response.data : [];
          debugPrint("Order Types List: $list");
          orderTypeList.assignAll(
            list.map((e) => OrderType.fromJson(e)).toList(),
          );
        },
      );
    } catch (e) {
      debugPrint("API Error: getOrderTypes | $e");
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
        response: await _repo.getVehicleTypes(),
        onSuccess: (message, response) {
          final List list = response.data;
          debugPrint("Vehicle List: $list");
          vehicleList.assignAll(
            list.map((e) => VehicleModel.fromJson(e)).toList(),
          );
        },
      );
    } catch (e) {
      debugPrint("API Error: getVehicleTypes | $e");
    } finally {
      isLoading.value = false;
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
        return orderType?.value ?? displayType.toLowerCase();
      }

      final MapSD drop1 = {
        ApiParams.key.location: dropOffLocationController1.value.text,
        ApiParams.key.coordinates: {
          ApiParams.key.lat: "75.8839",
          ApiParams.key.long: "22.7244",
        },
        ApiParams.key.name:
            receiverNameController1.value.text.capitalizeFirst.toString(),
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
      deliveryLocation.add(drop1);

      if (dropOffList.isNotEmpty && hasSecondDropOffDetails()) {
        final MapSD drop2 = {
          ApiParams.key.location: dropOffLocationController2.value.text,
          ApiParams.key.coordinates: {
            ApiParams.key.lat: "75.8647",
            ApiParams.key.long: "22.6926",
          },
          ApiParams.key.name:
              receiverNameController2.value.text.capitalizeFirst.toString(),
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
        };
        deliveryLocation.add(drop2);
      }

      final String selectedVehicleId =
          selectedSubVehicleIndex.value != -1
              ? subVehicleList[selectedSubVehicleIndex.value].sId ?? ""
              : vehicleList[selectedMainVehicleIndex.value].sId ?? "";

      final MapSD body = {
        ApiParams.key.truck: selectedVehicleId,
        ApiParams.key.currency: '﷼',
        ApiParams.key.totalDistance: 5.5,
        ApiParams.key.bidAmount:
            num.tryParse(bidAmountController.value.text) ?? 0,
        ApiParams.key.pickupLocation: {
          ApiParams.key.location: pickupLocationController.value.text,
          ApiParams.key.coordinates: {
            ApiParams.key.lat: "75.8937",
            ApiParams.key.long: "22.7533",
          },
          ApiParams.key.name:
              senderNameController.value.text.capitalizeFirst.toString(),
          ApiParams.key.phoneNumber: senderPhoneController.value.international,
          ApiParams.key.date: apiDate,
          ApiParams.key.time: pickupTimeController.value.text,
        },
        ApiParams.key.deliveryLocation: deliveryLocation,
      };

      debugPrint("API Request: createTrip | Body: $body");
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: true,
        successSnackbarHide: false,
        response: await _repo.createTrip(body: body),
        onSuccess: (message, response) async {
          final tripId = response.data['_id'];
          await userPreferences.setTripId(tripId);
          savedTripId.value = tripId;
          debugPrint("Trip Created Successfully | ID: $tripId");

          clearControllers();
          final biddingController = Get.find<CustomerBiddingController>();
          final bottomBarController = Get.find<CustomerBottomBarController>();

          biddingController.isBiddingAvailable.value = true;
          biddingController.getTripDetails(tripId);
          bottomBarController.changeIndex(3);
          biddingController.startTimer();
          if (context.mounted) context.pop();
        },
      );
    } catch (e) {
      debugPrint("API Error: createTrip | $e");
    } finally {
      isLoading.value = false;
    }
  }

  //------------------------------------------clear / reset functions---------------------
  void clearControllers() {
    senderNameController.value.clear();
    senderPhoneController.value = const PhoneNumber(
      isoCode: IsoCode.SA,
      nsn: '',
    );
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
    receiverPhoneController1.value = const PhoneNumber(
      isoCode: IsoCode.SA,
      nsn: '',
    );
    dropOffLocationController1.value.clear();
    orderTypeController2.value.clear();
    weightController2.value.clear();
    lengthController2.value.clear();
    widthController2.value.clear();
    heightController2.value.clear();
    descriptionController2.value.clear();
    receiverNameController2.value.clear();
    receiverPhoneController2.value = const PhoneNumber(
      isoCode: IsoCode.SA,
      nsn: '',
    );
    dropOffLocationController2.value.clear();
    changeVehicle();
    dropOffList.clear();
    bidAmountController.value.clear();
  }
}
