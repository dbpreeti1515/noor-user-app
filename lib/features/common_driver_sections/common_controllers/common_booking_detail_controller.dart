import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/single_driver/booking_section/controllers/single_bookings_controller.dart';
import 'package:seer_app/features/common_driver_sections/common_driver_models/booking_trips_model.dart';
import 'package:seer_app/features/common_driver_sections/common_repositories/bookings_repo.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';
import 'package:seer_app/utils/components/snackbar/app_snackbar.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class CommonBookingDetailController extends GetxController {
  // *************************** Rx Variables ***************************
  final RxBool isLoading = false.obs;
  var bookingDetailData = Rxn<BookingDetailData>();
  var selectedReasonIndex = (-1).obs;
  final commentController = TextEditingController();

  List<String> get reasons => [
    L10n.tr.sd_accidentOrCollision,
    L10n.tr.sd_vehicleBreakdown,
    L10n.tr.sd_truckFireOrSmokeDetected,
    L10n.tr.sd_driverHealthIssueMedicalEmergency,
    L10n.tr.sd_roadBlockUnsafeRoute,
    L10n.tr.sd_cargoTamperingOrTheftAttempt,
    L10n.tr.sd_fuelShortageOrRefuelingIssue,
    L10n.tr.sd_stoppedByPoliceOrAuthorities,
  ];

  void selectReason(int index) {
    selectedReasonIndex.value = index;
  }

  @override
  void onClose() {
    commentController.dispose();
    super.onClose();
  }

  // *************************** Dependencies Injection ***************************
  final BookingsRepo bookingsRepo = BookingsRepo();

  // *************************** Api Call ***************************
  Future<void> getBookingDetail(String id, BuildContext context) async {
    try {
      if (context.mounted) {
        context.pushNamed(RouteConstants.bookingDetailScreen);
      }
      isLoading.value = true;
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: await bookingsRepo.getBookingDetail(id),
        onSuccess: (message, response) {
          bookingDetailData.value = BookingDetailData.fromJson(response.data);
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> startTrip(String tripId, BuildContext context) async {
    try {
      FullScreenLoader.show();
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: true,
        successSnackbarHide: true,
        response: await bookingsRepo.startTrip(tripId: tripId),
        onSuccess: (message, response) {
          context.pushNamed(RouteConstants.bookingMapDetail);
        },
        onError: (message, response) {
          AppSnackBar.showSnackbar(context: context, title: message);
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      FullScreenLoader.stopLoading();
    }
  }

  Future<void> cancelTrip({
    required String tripId,
    required BuildContext context,
  }) async {
    if (selectedReasonIndex.value == -1) {
      AppSnackBar.showSnackbar(context: context, title: "Please select reason");
      return;
    }
    try {
      FullScreenLoader.show();
      final body = {
        ApiParams.key.reason:
            "${reasons[selectedReasonIndex.value]} , ${commentController.text.trim()}",
      };
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: true,
        successSnackbarHide: false,
        response: await bookingsRepo.cancelTrip(id: tripId, body: body),
        onSuccess: (message, response) {
          if (Get.isRegistered<SingleBookingsController>()) {
            Get.find<SingleBookingsController>().getScheduleTrips(
              isRefresh: true,
            );
            Get.find<SingleBookingsController>().getCancelledTrips(
              isRefresh: true,
            );
          }
          context.pop();
          context.pop();
          clearControllers();
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      FullScreenLoader.stopLoading();
    }
  }

  // *************************** Clear Controllers ***************************
  void clearControllers() {
    selectedReasonIndex.value = -1;
    commentController.clear();
  }
}
