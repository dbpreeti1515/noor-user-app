import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/data/services/socket/socket_service.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/model/bid_model.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/views/widgets/bid_timer.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/delivery_dashboard_controller.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/model/trip_model.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/repositories/delivery_dash_repo.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/utils/Api%20Constants/api_constants.dart';

class BiddingController extends GetxController {
  final DeliveryDashRepo _repo = DeliveryDashRepo();
  final SocketService _socketService = SocketService();

  // ************************ Controllers ************************
  final TextEditingController cancelController = TextEditingController();

  // ************************ Rx Variables ************************
  var isBiddingAvailable = false.obs;
  var isLoading = false.obs;
  RxInt minutes = 30.obs;
  RxInt seconds = 59.obs;

  Timer? _timer;

  // Trip and Bids
  Rx<TripData?> tripData = Rx<TripData?>(null);
  RxList<BidModel> driverBids = <BidModel>[].obs;

  // Selected Bid Detail for BottomSheet
  Rx<BidModel?> selectedBidDetail = Rx<BidModel?>(null);
  RxBool isBidDetailLoading = false.obs;

  // Search Animation
  RxBool showInitialSearch = false.obs;

  @override
  void onInit() {
    super.onInit();
    final deliveryController = Get.find<DeliveryDashboardController>();

    // Start 5-second search animation timer
    _startSearchTimer();

    // Initial fetch if ID exists
    // Always try to fetch trip details on init to recover any active bidding session
    getTripDetails(deliveryController.savedTripId.value);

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
    if (Get.isRegistered<DeliveryDashboardController>()) {
      final deliveryController = Get.find<DeliveryDashboardController>();
      if (deliveryController.savedTripId.value.isNotEmpty) {
        _socketService.leaveTrip(deliveryController.savedTripId.value);
      }
    }
    // Note: We don't dispose the entire socket service here as it might be used elsewhere
    super.onClose();
  }

  // ************************ Methods ************************

  Future<void> getTripDetails(String tripId) async {
    try {
      isLoading.value = true;
      final deliveryController = Get.find<DeliveryDashboardController>();

      ApiResponseHandler.handleResponse(
        response: await _repo.getTripDetails(),
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        onSuccess: (message, response) {
          if (response.data != null) {
            dynamic responseData = response.data;
            Map<String, dynamic>? tripMap;

            if (responseData is List) {
              if (responseData.isNotEmpty) {
                tripMap = responseData.first as Map<String, dynamic>;
              }
            } else if (responseData is Map<String, dynamic>) {
              tripMap = responseData;
            }

            if (tripMap != null) {
              final data = TripData.fromJson(tripMap);
              tripData.value = data;

              if (data.biddList != null) {
                driverBids.value =
                    data.biddList!.map((e) => BidModel.fromJson(e)).toList();
              }

              // Logic for Timer persistence (app restart/reinstall)
              // We prioritize closedAt from the server if available
              _calculateRemainingTime(data);

              if (minutes.value > 0 || seconds.value > 0) {
                isBiddingAvailable.value = true;
                startTimer();
              } else {
                isBiddingAvailable.value = false;
              }

              if (data.id != null &&
                  deliveryController.savedTripId.value.isEmpty) {
                deliveryController.savedTripId.value = data.id!;
                deliveryController.userPreferences.setTripId(data.id!);
              }

              _setupSocket(data.id ?? tripId);
            } else {
              // No active trip found
              log("No active trip found, clearing savedTripId");
              tripData.value = null;
              driverBids.clear();
              isBiddingAvailable.value = false;
              deliveryController.savedTripId.value = '';
              deliveryController.userPreferences.removeTripId();
            }
          }
        },
      );
    } catch (e) {
      log("Error fetching trip details: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void _calculateRemainingTime(TripData data) {
    // If closedAt is available, it's the most accurate deadline
    // Otherwise fallback to createdAt + 30 minutes
    final deadline =
        data.closedAt ?? data.createdAt?.add(Duration(minutes: 30));

    if (deadline == null) {
      minutes.value = 0;
      seconds.value = 0;
      return;
    }

    final now = DateTime.now().toUtc();
    final remaining = deadline.difference(now);

    if (remaining.isNegative) {
      minutes.value = 0;
      seconds.value = 0;
    } else {
      minutes.value = remaining.inMinutes;
      seconds.value = remaining.inSeconds % 60;
    }
    log(
      "Synchronized Timer (${data.closedAt != null ? 'closedAt' : '30 min cap'}): ${minutes.value}m ${seconds.value}s",
    );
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

    _socketService.on('bid_received', (data) {
      log("New Bid Received via Socket: $data");
      if (data != null && data['bid'] != null) {
        try {
          final newBid = BidModel.fromJson(data['bid']);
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

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (minutes.value == 0 && seconds.value == 0) {
        _timer?.cancel();
        isBiddingAvailable.value = false;

        // Cleanup Socket Room when bidding ends
        if (Get.isRegistered<DeliveryDashboardController>()) {
          final deliveryController = Get.find<DeliveryDashboardController>();
          if (deliveryController.savedTripId.value.isNotEmpty) {
            _socketService.leaveTrip(deliveryController.savedTripId.value);
          }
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

  void _startSearchTimer() {
    showInitialSearch.value = true;
    Future.delayed(const Duration(seconds: 5), () {
      showInitialSearch.value = false;
    });
  }

  // ************************ Driver Detail Methods ************************

  Future<void> getBidderDetail(String bidId) async {
    try {
      isBidDetailLoading.value = true;
      selectedBidDetail.value = null; // Clear previous data

      ApiResponseHandler.handleResponse(
        response: await _repo.getBidderDetail(bidId),
        shouldShowSnackbar: true,
        onSuccess: (message, response) {
          if (response.data != null) {
            // Mapping the response to BidModel (assuming it contains driver and bid details)
            selectedBidDetail.value = BidModel.fromJson(response.data);
            log("Bidder Detail: ${response.data}");
          }
          log("Bidder Detail: ${response.data}");
        },
      );
    } catch (e) {
      log("Error fetching bidder detail: $e");
    } finally {
      isBidDetailLoading.value = false;
    }
  }

  // ************************ Cancel Bidding ************************

  Future<void> cancelBidding(BuildContext context) async {
    try {
      final tripId = tripData.value?.id;
      if (tripId == null) return;

      Map<String, dynamic> body = {
        "tripId": tripId,
        "reason": cancelController.text,
      };

      isLoading.value = true;

      ApiResponseHandler.handleResponse(
        response: await _repo.cancelTrip(body: body),
        onSuccess: (message, response) {
          final deliveryController = Get.find<DeliveryDashboardController>();
          tripData.value = null;
          driverBids.clear();
          isBiddingAvailable.value = false;
          deliveryController.savedTripId.value = '';
          deliveryController.userPreferences.removeTripId();

          context.pop();
          cancelController.clear();
        },
      );
    } catch (e) {
      log("Error canceling bidding: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
