import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/data/services/socket/socket_service.dart';
import 'package:seer_app/features/single_driver/home_section/models/active_bids_details_model.dart';
import 'package:seer_app/features/single_driver/home_section/models/active_bids_model.dart';
import 'package:seer_app/features/single_driver/home_section/repositories/home_repo.dart';
import 'package:seer_app/utils/api_constants/api_constants.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/features/single_driver/home_section/views/widgets/home_dashboard_overlay.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/utils/components/snackbar/app_snackbar.dart';

class HomeController extends GetxController {
  final HomeRepo homeRepo = HomeRepo();

  // --- Bid State Management ---
  final activeBids = <ActiveData>[].obs;
  final activeBidsDetails = ActiveBidDetailsData().obs;
  final showNoBidSheet = false.obs;

  RxBool isLoading = false.obs;
  RxBool isMoreLoading = false.obs;
  RxInt page = 1.obs;
  RxInt limit = 5.obs;
  RxInt totalPages = 1.obs;

  // --- Home UI State Management ---
  var bidShowSwitch = false.obs;
  var hasDisplayedJobs = false.obs;
  bool hasShownNoBidSheet = false;
  var isDashboardOpen = false.obs;
  var showJobWonView = false.obs;
  final Rxn<ActiveData> wonTrip = Rxn<ActiveData>();

  @override
  void onInit() {
    super.onInit();
    _loadSwitchState();
  }

  void _loadSwitchState() {
    final prefs = UserPreferences();
    final savedValue = prefs.getBidShowSwitch();
    bidShowSwitch.value = savedValue;
    hasDisplayedJobs.value = savedValue;

    if (savedValue) {
      _initSocket();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getActiveBids(refresh: true);
      });
    }
  }

  Future<void> _initSocket() async {
    final baseUrl = ApiConstants.baseUrls.url.replaceAll('/api/v1/', '');

    if (SocketService().socket?.connected ?? false) {
      log("Socket already connected");
      return;
    }

    SocketService().initSocket(
      baseUrl: baseUrl,
      onConnect: () {
        SocketService().joinFeed(UserPreferences().getUserId().toString());
      },
    );

    SocketService().off('new_trip_available');

    SocketService().on('new_trip_available', (data) {
      log("Ã°Å¸Å¡â‚¬ New Trip Received: $data");

      if (data == null) return;

      try {
        final bidData = data['bid'] ?? data;
        final newBid = ActiveData.fromJson(bidData);

        int index = activeBids.indexWhere(
          (element) =>
              (element.tripId != null && element.tripId == newBid.tripId) ||
              (element.tripuuid != null && element.tripuuid == newBid.tripuuid),
        );

        if (index != -1) {
          activeBids[index] = newBid;
        } else {
          activeBids.insert(0, newBid);
        }

        activeBids.refresh();
      } catch (e) {
        log("Error parsing socket bid: $e");
      }
    });

    SocketService().off('bid_accepted');
    SocketService().on('bid_accepted', (data) {
      log("Ã°Å¸Å¡â‚¬ Bid Accepted: $data");
      if (data == null) return;

      try {
        final tripId = data['tripId'];
        final winningBidId = data['bidId'];
        if (tripId != null) {
          int index = activeBids.indexWhere((e) => e.tripId == tripId);
          if (index != -1) {
            final myBidId = activeBids[index].bidId;
            if (winningBidId == myBidId) {
              activeBids[index] = activeBids[index].copyWith(isWon: true);
              activeBids.refresh();
              SocketService().leaveTrip(tripId);
            } else {
              activeBids.removeAt(index);
              activeBids.refresh();
              showNoBidSheet.value = true;
            }
          }
        }
      } catch (e) {
        log("Error handling bid_accepted: $e");
      }
    });

    SocketService().off('trip_cancelled');
    SocketService().on('trip_cancelled', (data) {
      log("Ã°Å¸Å¡â‚¬ Trip Cancelled: $data");
      if (data == null) return;

      try {
        final tripId = data['tripId'];
        if (tripId != null) {
          activeBids.removeWhere((e) => e.tripId == tripId);
          activeBids.refresh();
          Fluttertoast.showToast(msg: L10n.tr.sd_tripCancelledByCustomer);
          SocketService().leaveTrip(tripId);
        }
      } catch (e) {
        log("Error handling trip_cancelled: $e");
      }
    });
  }

  Future<void> onToggleSwitch(
    bool value, {
    RefreshController? refreshController,
  }) async {
    bidShowSwitch.value = value;
    hasDisplayedJobs.value = value;
    await UserPreferences().setBidShowSwitch(value);

    if (value == true) {
      _initSocket();
      await getActiveBids(refresh: true, refreshController: refreshController);
    } else {
      SocketService().dispose();
      resetBids();
      hasShownNoBidSheet = true;
    }
  }

  void resetBids() {
    page.value = 1;
    totalPages.value = 1;
    activeBids.clear();
    activeBidsDetails.value = ActiveBidDetailsData();
  }

  // --- API Methods ---
  Future<bool> getActiveBids({
    bool refresh = false,
    RefreshController? refreshController,
  }) async {
    if (isLoading.value && !refresh && !isMoreLoading.value) return false;

    if (refresh) {
      page.value = 1;
      refreshController?.resetNoData();
    }

    if (activeBids.isEmpty) isLoading.value = true;

    try {
      final queryParams = {
        ApiParams.key.page: page.value.toString(),
        ApiParams.key.limit: limit.value.toString(),
      };

      final response = await homeRepo.getActiveBids(queryParams);

      return ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: response,
        onSuccess: (message, response) {
          final List list = response.data;
          final newList = list.map((e) => ActiveData.fromJson(e)).toList();

          if (page.value == 1) {
            activeBids.assignAll(newList);
          } else {
            activeBids.addAll(newList);
          }
          totalPages.value =
              response.pagination?['totalPages'] ?? totalPages.value;
        },
      );
    } catch (e) {
      log(e.toString());
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadMoreBids(RefreshController refreshController) async {
    if (isMoreLoading.value) return;
    if (page.value >= totalPages.value) {
      refreshController.loadNoData();
      return;
    }

    isMoreLoading.value = true;
    page.value++;

    final success = await getActiveBids(refreshController: refreshController);
    isMoreLoading.value = false;

    if (success) {
      refreshController.loadComplete();
    } else {
      page.value--;
      refreshController.loadFailed();
    }
  }

  Future<void> getActiveBidsDetails(String id) async {
    isLoading.value = true;
    try {
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: await homeRepo.getActiveBidsDetails(id),
        onSuccess: (message, response) {
          activeBidsDetails.value = ActiveBidDetailsData.fromJson(
            response.data,
          );
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> placeBid(
    BuildContext context, {
    required tripId,
    required String amount,
  }) async {
    try {
      final data = {
        ApiParams.key.tripId: tripId,
        ApiParams.key.bidAmount: amount,
      };
      final response = await homeRepo.placeBid(data);
      return ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: response,
        onSuccess: (message, response) {
          final bidId = response.data['_id'];

          int index = activeBids.indexWhere((e) => e.tripId == tripId);
          if (index != -1) {
            activeBids[index] = activeBids[index].copyWith(bidId: bidId);
            activeBids.refresh();
          }

          if (context.mounted) {
            AppSnackBar.showSnackbar(context: context, title: message);
          }
          SocketService().joinTrip(tripId);
        },
      );
    } catch (e) {
      log(e.toString());
      return false;
    }
  }

  void handleBidPlacedAndTransition() {
    showJobWonView.value = true;
  }

  // --- Dashboard Overlay Management ---
  OverlayEntry? _dashboardOverlay;

  void toggleDashboardOverlay(
    BuildContext context, {
    required int tripCount,
    required int bidCount,
  }) {
    if (isDashboardOpen.value) {
      removeDashboardOverlay();
    } else {
      showDashboardOverlay(context, tripCount, bidCount);
    }
  }

  void showDashboardOverlay(BuildContext context, int tripCount, int bidCount) {
    if (_dashboardOverlay != null) return;

    final overlay = Overlay.of(context);
    _dashboardOverlay = OverlayEntry(
      builder:
          (_) => HomeDashboardOverlay(
            onClose: removeDashboardOverlay,
            tripCount: tripCount,
            bidCount: bidCount,
          ),
    );

    overlay.insert(_dashboardOverlay!);
    isDashboardOpen.value = true;
  }

  void removeDashboardOverlay() {
    _dashboardOverlay?.remove();
    _dashboardOverlay = null;
    isDashboardOpen.value = false;
  }

  @override
  void onClose() {
    removeDashboardOverlay();
    super.onClose();
  }
}

















