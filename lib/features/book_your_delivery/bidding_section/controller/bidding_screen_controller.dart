import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/data/services/socket/socket_service.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/model/bid_model.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/delivery_dashboard_controller.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/model/trip_model.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/repositories/delivery_dash_repo.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/utils/api_constants/api_constants.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/views/widgets/timer_ended_bottomsheet.dart';

class BiddingController extends GetxController {
  // ========================= SERVICES =========================
  final DeliveryDashRepo _repo = DeliveryDashRepo();
  final SocketService _socketService = SocketService();
  // ========================= CONTROLLERS =========================
  final TextEditingController cancelController = TextEditingController();
  // ========================= STATE VARIABLES =========================

  var isBiddingAvailable = false.obs;
  var isLoading = false.obs;
  RxBool isCanceling = false.obs;
  RxBool showInitialSearch = false.obs;

  // ========================= TIMER =========================
  RxInt minutes = 30.obs;
  RxInt seconds = 59.obs;
  Timer? _timer;

  // ========================= DATA =========================
  Rx<TripData?> tripData = Rx<TripData?>(null);
  RxList<BidModel> driverBids = <BidModel>[].obs;

  // ========================= BID DETAIL =========================
  Rx<BidModel?> selectedBidDetail = Rx<BidModel?>(null);
  RxBool isBidDetailLoading = false.obs;

  // ========================= LIFECYCLE =========================

  @override
  void onInit() {
    super.onInit();
    final deliveryController = Get.find<DeliveryDashboardController>();
    _startSearchTimer();

    /// Always try to restore trip if exists
    getTripDetails(deliveryController.savedTripId.value);

    /// Listen to tripId changes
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
    super.onClose();
  }

  // ============================================================
  //  FETCH TRIP DETAILS
  // ============================================================
  Future<void> getTripDetails(String tripId) async {
    try {
      if (tripData.value?.id == tripId &&
          tripId.isNotEmpty &&
          driverBids.isNotEmpty) {
        return;
      }

      isLoading.value = true;
      final deliveryController = Get.find<DeliveryDashboardController>();

      final response = await _repo.getTripDetails(tripId: tripId);

      ApiResponseHandler.handleResponse(
        response: response,
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        onSuccess: (message, apiResponse) {
          dynamic dataJson = apiResponse.data;

          if (dataJson == null) {
            dataJson = response;
          }

          if (dataJson != null) {
            if (dataJson is String) {
              try {
                dataJson = jsonDecode(dataJson);
              } catch (e) {
                log("Error decoding trip details JSON string: $e");
              }
            }

            Map<String, dynamic>? tripMap;

            if (dataJson is List && dataJson.isNotEmpty) {
              tripMap = dataJson.first as Map<String, dynamic>;
            } else if (dataJson is Map) {
              final Map<String, dynamic> castedMap = Map<String, dynamic>.from(
                dataJson,
              );
              if (castedMap.containsKey('data') &&
                  castedMap['data'] is Map<String, dynamic>) {
                tripMap = castedMap['data'];
              } else if (castedMap.containsKey('trip') &&
                  castedMap['trip'] is Map<String, dynamic>) {
                tripMap = castedMap['trip'];
              } else {
                tripMap = castedMap;
              }
            }

            if (tripMap != null &&
                (tripMap.containsKey('_id') ||
                    tripMap.containsKey('id') ||
                    tripMap.containsKey('biddList'))) {
              final data = TripData.fromJson(tripMap);
              tripData.value = data;

              if (data.biddList != null) {
                driverBids.value =
                    data.biddList!.map((e) {
                      dynamic item = e;
                      if (item is String) {
                        try {
                          item = jsonDecode(item);
                        } catch (e) {
                          log("Error decoding individual bid JSON: $e");
                        }
                      }
                      if (item is Map) {
                        return BidModel.fromJson(
                          Map<String, dynamic>.from(item),
                        );
                      }
                      return BidModel();
                    }).toList();
              }

              _calculateRemainingTime(data);

              if (minutes.value > 0 || seconds.value > 0) {
                isBiddingAvailable.value = true;
                startTimer();
              } else {
                isBiddingAvailable.value = false;
              }

              if (data.id != null &&
                  deliveryController.savedTripId.value != data.id) {
                deliveryController.savedTripId.value = data.id!;
                deliveryController.userPreferences.setTripId(data.id!);
              }

              _setupSocket(data.id ?? tripId);
            } else {
              log("No valid trip fields found in response data");
              _clearTripData(deliveryController);
            }
          } else {
            _clearTripData(deliveryController);
          }
        },
        onError: (msg, res) {
          _clearTripData(deliveryController);
        },
      );
    } catch (e) {
      log("Error fetching trip details: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void _clearTripData(DeliveryDashboardController deliveryController) {
    tripData.value = null;
    driverBids.clear();
    isBiddingAvailable.value = false;
    if (deliveryController.savedTripId.value.isNotEmpty) {
      deliveryController.userPreferences.removeTripId();
    }
  }

  // ============================================================
  // 🔹 TIMER LOGIC
  // ============================================================
  void _calculateRemainingTime(TripData data) {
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
    log("Timer Synchronized: ${minutes.value}m ${seconds.value}s");
  }

  // ============================================================
  // 🔹 SOCKET
  // ============================================================
  void _setupSocket(String tripId) async {
    final baseUrl = ApiConstants.baseUrls.url.replaceAll('/api/v1/', '');
    await _socketService.initSocket(
      baseUrl,
      onConnect: () {
        log("Socket connected, joining trip: $tripId");
        _socketService.joinTrip(tripId);
      },
    );

    if (_socketService.socket?.connected ?? false) {
      _socketService.joinTrip(tripId);
    }

    /// New Bid Listener
    _socketService.on('bid_received', (data) {
      log("New Bid Received via Socket: $data");

      if (data == null) return;

      try {
        dynamic parsedData = data;
        if (data is String) {
          try {
            parsedData = jsonDecode(data);
          } catch (e) {
            log("Error json-decoding bid_received data: $e");
          }
        }

        if (parsedData == null) return;

        final bidData =
            (parsedData is Map && parsedData.containsKey('bid'))
                ? parsedData['bid']
                : parsedData;

        if (bidData is! Map<String, dynamic>) {
          log("Check: bidData is not a Map, it is: ${bidData.runtimeType}");
          return;
        }

        final newBid = BidModel.fromJson(bidData);

        int index = driverBids.indexWhere((element) => element.id == newBid.id);
        if (index != -1) {
          driverBids[index] = newBid;
        } else {
          driverBids.insert(0, newBid);
        }
        driverBids.refresh();
      } catch (e) {
        log("Error parsing socket bid: $e");
      }
    });

    _socketService.on('tripUpdate', (data) {
      log("Trip Update via Socket: $data");
      if (data != null) {
        try {
          dynamic parsedData = data;
          if (data is String) {
            parsedData = jsonDecode(data);
          }

          if (parsedData is Map<String, dynamic>) {
            tripData.value = TripData.fromJson(parsedData);
          }
        } catch (e) {
          log("Error parsing tripUpdate: $e");
        }
      }
    });

    // _socketService.on('new_trip_available', (data) {
    //   log("New Trip Available via Socket: $data");
    // });

    _socketService.on('connect_error', (err) {
      log("Socket Connect Error (BiddingController): $err");
    });
  }

  void setBiddingAvailable() {
    isBiddingAvailable.value = !isBiddingAvailable.value;
  }

  void startTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (minutes.value == 0 && seconds.value == 0) {
        _timer?.cancel();
        isBiddingAvailable.value = false;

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

  Future<void> getBidderDetail(String bidId) async {
    try {
      isBidDetailLoading.value = true;
      selectedBidDetail.value = null;

      ApiResponseHandler.handleResponse(
        response: await _repo.getBidderDetail(bidId),
        shouldShowSnackbar: false,
        onSuccess: (message, response) {
          if (response.data != null) {
            dynamic data = response.data;
            if (data is String) {
              try {
                data = jsonDecode(data);
              } catch (e) {
                log("Error decoding bidder detail JSON: $e");
              }
            }

            if (data is Map) {
              selectedBidDetail.value = BidModel.fromJson(
                Map<String, dynamic>.from(data),
              );
            }
          }
        },
      );
    } catch (e) {
      log("Error fetching bidder detail: $e");
    } finally {
      isBidDetailLoading.value = false;
    }
  }

  Future<void> cancelBidding(BuildContext context) async {
    try {
      final tripId = tripData.value?.id;
      if (tripId == null) return;

      isCanceling.value = true;
      Map<String, dynamic> body = {"reason": cancelController.text};

      ApiResponseHandler.handleResponse(
        response: await _repo.cancelTrip(id: tripId, body: body),
        onSuccess: (message, response) {
          final deliveryController = Get.find<DeliveryDashboardController>();
          tripData.value = null;
          driverBids.clear();
          isBiddingAvailable.value = false;
          deliveryController.savedTripId.value = '';
          deliveryController.userPreferences.removeTripId();
          _timer?.cancel();
          _socketService.leaveTrip(tripId);

          context.pop();
          cancelController.clear();
        },
      );
    } catch (e) {
      log("Error canceling bidding: $e");
    } finally {
      isCanceling.value = false;
    }
  }

  Future<void> initiatePayment(BuildContext context, BidModel bidDetail) async {
    final driver = bidDetail.driver;
    int amountInHalalas = 0;
    try {
      amountInHalalas =
          (double.parse(bidDetail.bidAmount.toString()) * 100).toInt();
    } catch (e) {
      amountInHalalas = 10000; // Fallback
    }

    final result = await context.pushNamed<bool>(
      RouteConstants.moyasarPayment,
      extra: {
        'amount': amountInHalalas,
        'description': 'Driver Payment: ${driver?.fullName ?? "No Name"}',
      },
    );

    if (result == true) {
      if (bidDetail.id != null) {
        await acceptBid(context, bidDetail.id!);
      }
    }
  }

  Future<void> acceptBid(BuildContext context, String bidId) async {
    try {
      isLoading.value = true;
      ApiResponseHandler.handleResponse(
        response: await _repo.acceptBid(bidId),
        onSuccess: (message, response) {
          context.pop();
          print("bidId----💥💥💢$bidId");
          print("Bid accepted successfully");
          print("Response: $response");

          final deliveryController = Get.find<DeliveryDashboardController>();
          final tripId = tripData.value?.id;

          // Clear all bidding-related state
          tripData.value = null;
          driverBids.clear();
          isBiddingAvailable.value = false;

          // Cleanup resources
          _timer?.cancel();
          if (tripId != null) {
            _socketService.leaveTrip(tripId);
          }

          // Clear stored trip ID
          deliveryController.savedTripId.value = '';
          deliveryController.userPreferences.removeTripId();
        },
      );
    } catch (e) {
      log("Error accepting bid: $e");
    } finally {
      isLoading.value = false;
    }
  }
}

void showTimerEndedBottomSheet(BuildContext context) {
  TimerEndedBottomSheet.show(context);
}
