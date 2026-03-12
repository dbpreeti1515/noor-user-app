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
        final data = TripData.fromJson(response.data);
        tripData.value = data;

        if (data.biddList != null) {
          driverBids.value =
              data.biddList!.map((e) => BidModel.fromJson(e)).toList();
        }

        // Logic for Timer persistence (app restart)
        // We use 10 minutes from createdAt as the deadline
        if (data.createdAt != null) {
          _calculateRemainingTime(data.createdAt!);

          if (minutes.value > 0 || seconds.value > 0) {
            isBiddingAvailable.value = true;
            startTimer();
          } else {
            isBiddingAvailable.value = false;
          }
        }

        _setupSocket(tripId);
      }
    } catch (e) {
      log("Error fetching trip details: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void _calculateRemainingTime(DateTime createdAt) {
    final deadline = createdAt.add(Duration(minutes: 10));
    final now =
        DateTime.now().toUtc(); // Use UTC for consistency with parsed createdAt
    final remaining = deadline.difference(now);

    if (remaining.isNegative) {
      minutes.value = 0;
      seconds.value = 0;
    } else {
      minutes.value = remaining.inMinutes;
      seconds.value = remaining.inSeconds % 60;
    }
    log("Synchronized Timer (10 min cap): ${minutes.value}m ${seconds.value}s");
  }

  void _setupSocket(String tripId) async {
    final baseUrl = ApiConstants.baseUrls.url.replaceAll('/api/v1/', '');
    await _socketService.initSocket(
      baseUrl,
      onConnect: () {
        _socketService.joinTrip(tripId);
      },
    );

    _socketService.joinTrip(tripId);

    _socketService.on('orderBids', (data) {
      log("New Bid Received via Socket: $data");
      if (data != null) {
        try {
          final newBid = BidModel.fromJson(data);
          int index = driverBids.indexWhere(
            (element) => element.id == newBid.id,
          );
          if (index != -1) {
            driverBids[index] = newBid;
          } else {
            driverBids.insert(0, newBid);
          }
          driverBids.refresh();
        } catch (e) {
          log("Error parsing socket bid: $e");
        }
      }
    });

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

  void startTimer() {
    // Prevent multiple timers
    _timer?.cancel();

    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      if (minutes.value == 0 && seconds.value == 0) {
        _timer?.cancel();
        isBiddingAvailable.value = false;

        // Cleanup Socket Room when bidding ends
        final deliveryController = Get.find<DeliveryDashboardController>();
        if (deliveryController.savedTripId.value.isNotEmpty) {
          _socketService.leaveTrip(deliveryController.savedTripId.value);
        }

        if (Get.context != null && Get.context!.mounted) {
          showTimerEndedBottomSheet(Get.context!);
        }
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
