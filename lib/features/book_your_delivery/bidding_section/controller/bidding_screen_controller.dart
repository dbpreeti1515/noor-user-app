import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/services/socket/socket_service.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/model/bid_model.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/views/widgets/bid_timer.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/delivery_dashboard_controller.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/model/trip_model.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/repositories/delivery_dash_repo.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/utils/Api%20Constants/api_constants.dart';

class BiddingController extends GetxController {
  final DeliveryDashRepo _repo = DeliveryDashRepo();
  final SocketService _socketService = SocketService();

  // ************************ Controllers ************************
  final TextEditingController cancelController = TextEditingController();

  // ************************ Rx Variables ************************
  var isBiddingAvailable = false.obs;
  var isLoading = false.obs;
  RxInt minutes = 10.obs;
  RxInt seconds = 59.obs;

  Timer? _timer;

  // Trip and Bids
  Rx<TripData?> tripData = Rx<TripData?>(null);
  RxList<BidModel> driverBids = <BidModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    final deliveryController = Get.find<DeliveryDashboardController>();

    // Initial fetch if ID exists
    if (deliveryController.savedTripId.value.isNotEmpty) {
      getTripDetails(deliveryController.savedTripId.value);
    }

    // Listen for future changes
    ever(deliveryController.savedTripId, (tripId) {
      if (tripId.isNotEmpty) {
        getTripDetails(tripId);
      } else {
        tripData.value = null;
        driverBids.clear();
      }
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    final deliveryController = Get.find<DeliveryDashboardController>();
    if (deliveryController.savedTripId.value.isNotEmpty) {
      _socketService.leaveTrip(deliveryController.savedTripId.value);
    }
    // Note: We don't dispose the entire socket service here as it might be used elsewhere
    super.onClose();
  }

  // ************************ Methods ************************

  Future<void> getTripDetails(String tripId) async {
    try {
      isLoading.value = true;
      final response = await _repo.getTripDetails(tripId: tripId);
      log("Trip Details Response: ${response.data}");
      if (response.status == Status.success && response.data != null) {
        // If the API returns the trip object directly in response.data
        final data = TripData.fromJson(response.data);
        tripData.value = data;

        // Initialize driver bids from the trip data if available
        if (data.biddList != null) {
          driverBids.value =
              data.biddList!.map((e) => BidModel.fromJson(e)).toList();
        }

        // Initialize Socket
        _setupSocket(tripId);
      }
    } catch (e) {
      log("Error fetching trip details: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void _setupSocket(String tripId) async {
    final baseUrl = ApiConstants.baseUrls.url.replaceAll('/api/v1/', '');
    await _socketService.initSocket(
      baseUrl,
      onConnect: () {
        _socketService.joinTrip(tripId);
      },
    );

    // Initial join if already connected
    _socketService.joinTrip(tripId);

    // Listen for new bids
    _socketService.on('orderBids', (data) {
      log("New Bid Received via Socket: $data");
      if (data != null) {
        try {
          final newBid = BidModel.fromJson(data);
          // Update or add the bid in the list
          int index = driverBids.indexWhere(
            (element) => element.id == newBid.id,
          );
          if (index != -1) {
            driverBids[index] = newBid;
          } else {
            driverBids.insert(0, newBid);
          }
          driverBids.refresh(); // Ensure UI reflects the change
        } catch (e) {
          log("Error parsing socket bid: $e");
        }
      }
    });

    // Listen for trip updates (e.g., status changes)
    _socketService.on('tripUpdate', (data) {
      log("Trip Update via Socket: $data");
      if (data != null) {
        tripData.value = TripData.fromJson(data);
      }
    });
  }

  void setBiddingAvailable() {
    isBiddingAvailable.value = !isBiddingAvailable.value;
  }

  void startTimer(BuildContext context) {
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      if (minutes.value == 0 && seconds.value == 0) {
        _timer?.cancel();
        isBiddingAvailable.value = false;
        showTimerEndedBottomSheet(context);
      } else {
        if (seconds.value == 0) {
          minutes.value--;
          seconds.value = 59;
        } else {
          seconds.value--;
        }
      }
    });
  }
}
